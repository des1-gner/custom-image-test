FROM public.ecr.aws/deep-learning-containers/pytorch-inference:2.5.1-cpu-py311-ubuntu22.04-sagemaker-v1.53

ENV SHELL=/bin/bash
ENV NB_USER=sagemaker-user
ENV NB_UID=1000
ENV NB_GID=100

COPY requirements.txt /requirements.txt

RUN apt-get update \
    && apt-get install --no-install-recommends -y \
    libosmesa6-dev \
    && . /opt/conda/lib/python3.11/venv/scripts/common/activate \
    && pip install --no-cache-dir -r /requirements.txt \
    && deactivate \
    && rm /requirements.txt

USER 1000

ENTRYPOINT ["jupyter-lab"]
CMD ["--ServerApp.ip=0.0.0.0", "--ServerApp.port=8888", "--ServerApp.allow_origin=*", "--ServerApp.token=''", "--ServerApp.base_url=/jupyterlab/default"]