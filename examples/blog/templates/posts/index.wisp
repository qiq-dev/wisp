{% params Post[] posts, string query = "" %}
{% import Post from "../../models/post" %}
{% extends "layout.wisp" with ("Posts") %}

{# The list of posts, with a search box. #}
{% block content %}
<h1>Posts{% if query != "" %} matching "{{ query }}"{% endif %}</h1>
<ol>
{% for post in posts %}
    <li class="{{ loop->index % 2 == 0 ? "even" : "odd" }}{{ loop->last ? " last" : "" }}">
        {{ loop->index }}/{{ loop->length }}
        {% include "partials/post_card.wisp" with (post) %}
    </li>
{% else %}
    <li>No posts.</li>
{% endfor %}
</ol>
{% endblock %}
