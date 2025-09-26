FROM continuumio/miniconda3

WORKDIR /src/my-test-package-ll

COPY environment.yml /src/my-test-package-ll/

RUN conda install -c conda-forge gcc python=3.12 \
    && conda env update -n base -f environment.yml

COPY . /src/my-test-package-ll

RUN pip install --no-deps -e .
