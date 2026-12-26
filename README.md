# IEEE RAS TC on Optimization for Robotics Website

## Installing Dependencies

- `pip install pymdown-extensions==9.9.2`
- `pip install py-markdown-table==0.3.3`
- `pip install mkdocs==1.4.2`
- `pip install mkdocs-material==9.0.9`
- `pip install mkdocs-pymdownx-material-extras==2.4.2`
- `pip install mkdocs-blogging-plugin==2.2.2`

## Quickly Testing Website

- `git clone https://github.com/tcoptrob/tcoptrob.github.io.git`
- `cd tcoptrob.github.io`
- `mkdocs serve`
- Open browser and go to `http://127.0.0.1:8000/`

## Testing through Docker

First **build the image**:

- `cd .ci`
- `docker build -t tcopt .`

Then from the root of the repo:

- `docker run --rm -it --net=host -e DISPLAY -v ${HOME}/.Xauthority:/home/robot/.Xauthority -v "$(pwd)":/home/tcoptrob/src --entrypoint /bin/bash tcopt`
- *Inside the docker container:*
    - `cd src`
    - `mkdocs serve`
- Open browser and go to `http://127.0.0.1:8000/`

## Updating the Learning Roadmap

The Learning Roadmap page at `/roadmap/` serves a bundled copy of the [Robot Optimization Roadmap](https://github.com/RX-00/robot-optimization-roadmap). The exact source revision and third-party notices ship in [SOURCE.txt](src/assets/roadmap/SOURCE.txt), alongside the [roadmap license](src/assets/roadmap/LICENSE.txt). Ordinary MkDocs builds and previews use the committed bundle.

To import a reviewed roadmap commit, use Node 24, npm, Git and Python 3 from the root of this repository. Replace the example revision when importing a newer one.

```bash
./scripts/update-roadmap.sh c278022d7be6853b3fa5b0c13c50e204e6ffc745
mkdocs build
python3 -m http.server 8000 --bind 127.0.0.1 --directory docs
```

Open `http://127.0.0.1:8000/roadmap/#R6` and verify the selected topic, resources and navigation before committing the updated assets.
