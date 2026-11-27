{% params string title %}
<!doctype html>
<html>
<head>
    <title>{% block title %}{{ title }}{% endblock %} · Wisp Blog</title>
</head>
<body>
    {% include "partials/nav.wisp" %}
    <main>
        {% block content %}
        <p>Nothing here yet.</p>
        {% endblock %}
    </main>
</body>
</html>
