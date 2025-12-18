/**
 * 
 */
document.addEventListener("DOMContentLoaded", function () {
    const openModalBtn = document.getElementById('openModalBtn');
    const closeModalBtn = document.getElementById('closeModalBtn');
    const modalOverlay = document.getElementById('modalOverlay');
    const cancelBtn = document.getElementById('cancelBtn');
    const editBtn = document.getElementById('editBtn');

    if (openModalBtn) {
        openModalBtn.addEventListener('click', function () {
            modalOverlay.classList.remove('hidden');
        });
    }

    if (closeModalBtn) {
        closeModalBtn.addEventListener('click', function () {
            modalOverlay.classList.add('hidden');
        });
    }

    if (cancelBtn) {
        cancelBtn.addEventListener('click', function (e) {
            e.preventDefault();
            modalOverlay.classList.add('hidden');
        });
    }

    if (editBtn) {
        editBtn.addEventListener('click', function () {
            const row = editBtn.closest('tr'); // Corrected 'button' to 'editBtn'

            if (!row) {
                console.error("Row not found!");
                return;
            }

            const cells = row.querySelectorAll('td');

            if (cells.length < 7) {
                console.error("Expected more <td> elements in the row!");
                return;
            }

            const id = cells[0].textContent.trim();
            const title = cells[1].textContent.trim();
            const destination = cells[2].textContent.trim();
            const mapEmbedUrl = cells[3].textContent.trim();
            const guide = cells[4].textContent.trim();
            const price = cells[5].textContent.trim();
            const description = cells[6].textContent.trim();
            const existingFileName = cells[7].textContent.trim();

            document.getElementById('title').value = title;
            document.getElementById('destination').value = destination;
            document.getElementById('mapEmbedUrl').value = mapEmbedUrl;
            document.getElementById('price').value = price;
            document.getElementById('description').value = description;

            document.getElementById('action').value = 'edit';
            document.getElementById('tourId').value = id;

            const guideSelect = document.getElementById('guide');
            let found = false;
            for (let i = 0; i < guideSelect.options.length; i++) {
                const option = guideSelect.options[i];
                if (
                    option.text.trim().toLowerCase() === guide.toLowerCase() ||
                    option.value.trim().toLowerCase() === guide.toLowerCase()
                ) {
                    guideSelect.selectedIndex = i;
                    found = true;
                    break;
                }
            }
            if (!found) {
                guideSelect.selectedIndex = 0;
            }

            if (existingFileName) {
                const previewContainer = document.getElementById('preview-container');
                const img = document.createElement('img');
                img.src = `${pageContext.request.contextPath}/uploads/${existingFileName}`; // Fixed string interpolation
                img.alt = "Preview Image";
                img.style.maxWidth = "100px";
                previewContainer.innerHTML = '';
                previewContainer.appendChild(img);
            }

            document.getElementById('form-title').innerHTML = "Edit Tour Package";
            document.getElementById('tour-btn').innerHTML = "Save";
            modalOverlay.classList.remove('hidden');
        });
    }

	
	const imageInput = document.getElementById('images');
	const previewContainer = document.getElementById('preview-container');
	let selectedFiles = [];
	
	imageInput.addEventListener('change', (event) => {
	  const files = Array.from(event.target.files);
	
	  selectedFiles = selectedFiles.concat(files);
	  displayPreviews();
	});
	
	function displayPreviews() {
	  previewContainer.innerHTML = '';
	
	  selectedFiles.forEach((file, index) => {
	    const reader = new FileReader();
	    reader.onload = () => {
	      const previewBox = document.createElement('div');
	      previewBox.className = 'preview-box';
	
	      const img = document.createElement('img');
	      img.src = reader.result;
	
	      const removeBtn = document.createElement('button');
	      removeBtn.className = 'remove-btn';
	      removeBtn.innerHTML = '&times;';
	      removeBtn.addEventListener('click', () => {
	        selectedFiles.splice(index, 1);
	        displayPreviews();
	      });
	
	      previewBox.appendChild(img);
	      previewBox.appendChild(removeBtn);
	      previewContainer.appendChild(previewBox);
	    };
	    reader.readAsDataURL(file);
	  });
	}
	
	
	
		    
	
	console.log("DOM Fully Loaded");

	});