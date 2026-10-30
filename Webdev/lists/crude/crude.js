class crude{
	const singleton_flag = false;
	const CLASS_PREFIX = "crude-"

	producerList = []

	function create(target, template){}
	function update(target, id){}
	function delete_(target, id){}

	class producer{
		let fillOnConstuction = true;
		let products = []
		let template = '...';
		let root;

		function fetch(){}
		function render(p){}
		function fill(){
			fetch()
			for(p in products){
				root.appendChild(render(p));
			}
		}
		function sync(){
			//for(e in root.getChildren){
			//	if(e.id not in products.list(id)){
			//		e.remove();
			//	}
			//}
			root.innerHtml = '';
			fill();
		}

		function init(inh, e){
			root = e;
			template = inh.templates[e.type;]
		}
	};

	function getTarget(){}

	function create_producers(){
		for(e in document.getElementByClassName(CLASS_PREFIX + 'producer')){
			p = new producer(this, getTarget(p));
			producerList.append(p);
		}
	}

	function init(){
		fetch_templates();
		create_producers();
	}

	private:
		templates = {}
		function fetch_templates(){}
}
