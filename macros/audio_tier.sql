{#
    Buckets a 0.0-1.0 audio feature (energy, danceability, valence, ...) into a
    readable tier. Centralizing this keeps the logic consistent across models.
#}
{% macro audio_tier(column) %}
    case
        when {{ column }} >= 0.66 then 'High'
        when {{ column }} >= 0.33 then 'Medium'
        else 'Low'
    end
{% endmacro %}
