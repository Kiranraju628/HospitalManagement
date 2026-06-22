<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css"
	integrity="sha512-MV7K8+y+gLIBoVD59lQIYicR65iaqukzvf/nwasF0nqhPay5w/9lJmVM2hMDcnK1OnMGCdVK+iQrJ7lzPJQd1w=="
	crossorigin="anonymous" referrerpolicy="no-referrer" />

<link rel="stylesheet" href="<%=request.getContextPath()%>/component/custom.css">

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
	crossorigin="anonymous"></script>

<script>
// Prevent white flash by applying saved theme immediately before DOM content loads
(function() {
	const savedTheme = localStorage.getItem('theme') || 'light';
	document.documentElement.setAttribute('data-theme', savedTheme);
})();

document.addEventListener('DOMContentLoaded', () => {
	const toggleBtns = document.querySelectorAll('#themeToggle');
	
	toggleBtns.forEach(btn => {
		const icon = btn.querySelector('i');
		const updateIcon = (theme) => {
			if (theme === 'dark') {
				icon.className = 'fa-solid fa-sun';
			} else {
				icon.className = 'fa-solid fa-moon';
			}
		};
		
		// Initial setup
		const currentTheme = document.documentElement.getAttribute('data-theme') || 'light';
		updateIcon(currentTheme);
		
		btn.addEventListener('click', () => {
			const activeTheme = document.documentElement.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
			document.documentElement.setAttribute('data-theme', activeTheme);
			localStorage.setItem('theme', activeTheme);
			
			// Sync icons on all toggles on this page
			document.querySelectorAll('#themeToggle i').forEach(item => {
				if (activeTheme === 'dark') {
					item.className = 'fa-solid fa-sun';
				} else {
					item.className = 'fa-solid fa-moon';
				}
			});
		});
	});
});
</script>