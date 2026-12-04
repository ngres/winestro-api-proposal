#!/usr/bin/env ruby
# Generates docs/legacy-mapping.md from the `x-legacy` annotations in openapi.yaml.
# Usage: ruby tools/gen-legacy-mapping.rb [openapi.yaml] [docs/legacy-mapping.md]
require 'yaml'

src = ARGV[0] || File.join(__dir__, '..', 'openapi.yaml')
dst = ARGV[1] || File.join(__dir__, '..', 'docs', 'legacy-mapping.md')
spec = YAML.safe_load(File.read(src), aliases: true)
schemas = spec.dig('components', 'schemas')

def ref_name(ref) = ref.split('/').last

def type_of(s)
  return ref_name(s['$ref']) if s['$ref']
  if (a = s['allOf'] || s['oneOf']) && a.size == 1 && a[0]['$ref']
    return ref_name(a[0]['$ref'])
  end
  t = Array(s['type']).reject { |x| x == 'null' }.join('|')
  t = "#{t}<#{type_of(s['items'])}>" if s['items']
  t = "#{t} (#{s['format']})" if s['format']
  t.empty? ? 'object' : t
end

def esc(v) = v.to_s.gsub('|', '\\|').gsub("\n", ' ')

def values_str(leg)
  return '' unless leg && leg['values']
  leg['values'].map { |k, v| "`#{k}`=#{esc(v)}" }.join(', ')
end

# Collect rows for a schema, descending into inline objects and allOf members.
def rows_for(schema, prefix, schemas, out, depth = 0)
  return if depth > 4
  (schema['allOf'] || []).each do |part|
    if part['$ref']
      target = schemas[ref_name(part['$ref'])]
      rows_for(target, prefix, schemas, out, depth + 1) if target
    else
      rows_for(part, prefix, schemas, out, depth + 1)
    end
  end
  (schema['properties'] || {}).each do |name, prop|
    path = prefix.empty? ? name : "#{prefix}.#{name}"
    leg = prop['x-legacy']
    # Enum values may live on the referenced enum schema.
    target = prop['$ref'] && schemas[ref_name(prop['$ref'])]
    leg_values = leg || (target && target['type'] == 'string' && target['x-legacy'])
    flags = []
    flags << 'read-only' if prop['readOnly']
    flags << 'write-only' if prop['writeOnly']
    leg ||= leg_values if leg_values
    out << [path, type_of(prop), leg && leg['xml'], leg && leg['web'], values_str(leg_values), flags.join(' ')]
    inline = prop['properties'] || prop['allOf']&.any? { |p| !p['$ref'] || schemas.dig(ref_name(p['$ref']), 'properties') }
    if prop['properties']
      rows_for(prop, path, schemas, out, depth + 1)
    elsif prop['type'] == 'array' && prop.dig('items', 'properties')
      rows_for(prop['items'], "#{path}[]", schemas, out, depth + 1)
    elsif prop['allOf'] && inline && prop['allOf'].all? { |p| p['$ref'] } && prop['allOf'].size > 1
      rows_for(prop, path, schemas, out, depth + 1)
    end
  end
end

md = []
md << '# Legacy name mapping'
md << ''
md << '> Generated from the `x-legacy` annotations in `openapi.yaml` by `tools/gen-legacy-mapping.rb` — do not edit by hand.'
md << ''
md << '* **XML** = name in the XML API v24.0 (`wbo-API.php`), request parameter or response element.'
md << '* **Web** = form field / parameter name in the web application (`program.php`).'
md << '* **Values** = new enum value = legacy code.'
md << ''

md << '## Operations'
md << ''
md << '| Method | Path | XML action | Web app |'
md << '|---|---|---|---|'
spec['paths'].each do |path, item|
  item.each do |m, op|
    next unless %w[get post put patch delete].include?(m)
    leg = op['x-legacy'] || {}
    md << "| #{m.upcase} | `#{path}` | #{esc(leg['xml'])} | #{esc(leg['web'])} |"
  end
end
md << ''

enum_schemas, object_schemas = schemas.partition { |_, s| s['type'] == 'string' && s['enum'] }

md << '## Enumerations'
md << ''
md << '| Enum | Values | XML | Web | Legacy codes |'
md << '|---|---|---|---|---|'
enum_schemas.each do |name, s|
  leg = s['x-legacy'] || {}
  md << "| `#{name}` | #{s['enum'].map { |v| "`#{v}`" }.join(', ')} | #{esc(leg['xml'])} | #{esc(leg['web'])} | #{values_str(leg)} |"
end
md << ''

md << '## Schemas'
object_schemas.each do |name, s|
  next if %w[Problem PageMeta Amount WebhookEvent].include?(name)
  rows = []
  rows_for(s, '', schemas, rows)
  next if rows.empty?
  leg = s['x-legacy'] || {}
  md << ''
  md << "### #{name}"
  md << ''
  src_bits = []
  src_bits << "XML: #{leg['xml']}" if leg['xml']
  src_bits << "Web: #{leg['web']}" if leg['web']
  md << "_Legacy: #{esc(src_bits.join(' · '))}_" unless src_bits.empty?
  md << '' unless src_bits.empty?
  md << '| Attribute | Type | XML | Web | Values | Notes |'
  md << '|---|---|---|---|---|---|'
  rows.each do |path, type, xml, web, vals, flags|
    md << "| `#{path}` | #{esc(type)} | #{xml ? "`#{esc(xml)}`" : ''} | #{web ? "`#{esc(web)}`" : ''} | #{vals} | #{flags} |"
  end
end

Dir.mkdir(File.dirname(dst)) unless Dir.exist?(File.dirname(dst))
File.write(dst, md.join("\n") + "\n")
puts "wrote #{dst} (#{md.size} lines)"
