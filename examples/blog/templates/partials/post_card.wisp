{% params Post post %}
{% import Post from "../../models/post" %}
<article>
    <h2><a href="{{ post->url() }}">{{ post->title }}</a></h2>
    <p class="by">by {{ post->author->name }}{% if post->author->admin %} (admin){% endif %}</p>
    {% if len(post->tags) > 0 %}
    <p class="tags">{{ post->tags | join(", ") }}</p>
    {% endif %}
</article>
