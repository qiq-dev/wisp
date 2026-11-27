{% params Post post, map[string, int] stats %}
{% import Post from "../../models/post" %}
{% extends "./base.wisp" with (post->title) %}

{% block title %}{{ post->title | upper }}{% endblock %}

{% block article %}
<div class="body">{{ post->body | nl2br }}</div>
<dl>
{% for name, count in stats %}
    <dt>{{ name | capitalize }}</dt><dd>{{ "%05d" | format(count) }}</dd>
{% endfor %}
</dl>
{% set words = len(explode(" ", post->body)) %}
<p>{{ words }} words, {{- " " -}} rendered with {% raw %}{{ wisp }}{% endraw %}.</p>
{% endblock %}
