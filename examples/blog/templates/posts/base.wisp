{% params string title %}
{% extends "layout.wisp" with (title) %}

{% block content %}
<div class="post">
    {% block article %}{% endblock %}
    <footer>{% block footer %}Thanks for reading.{% endblock %}</footer>
</div>
{% endblock %}
