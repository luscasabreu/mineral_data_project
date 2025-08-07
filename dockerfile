FROM apache/airflow:2.6.3

USER root

# Instala dependências adicionais se necessário
RUN apt-get update && \
    apt-get install -y openjdk-11-jdk && \
    apt-get clean

# Instala bibliotecas Python adicionais
USER airflow
RUN pip install apache-airflow-providers-apache-spark pandas

# Copia DAGs e plugins para dentro da imagem (opcional)
COPY dags/ /opt/airflow/dags/
COPY plugins/ /opt/airflow/plugins/
