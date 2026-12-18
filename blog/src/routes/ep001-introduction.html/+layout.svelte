<!--
  Blog article (Text artifact): "[TITLE PLACEHOLDER]" — UNPUBLISHED DRAFT.
  Reachable at its exact URL, but unlisted and noindexed until blog-publish runs.
  Companion to the ep001 introduction video (CodingBoothPromotion).
-->
<script lang="ts">
	import TextPage from '$lib/components/TextPage.svelte';
	import ViewCount from '$lib/components/ViewCount.svelte';
	import FirebaseComments from '$lib/components/FirebaseComments.svelte';
</script>

<TextPage
	title="[TITLE PLACEHOLDER]"
	description="CodingBooth creates isolated, repeatable development environments called booths — the exact toolchains your project needs, the same today and next week, and the same for everyone on the team, from the new hire to the AI agent."
	type="article"
	noindex
>
	<slot />
	<ViewCount />
	<FirebaseComments />
</TextPage>
