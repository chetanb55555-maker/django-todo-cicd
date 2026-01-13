FROM python:3.10

WORKDIR /data

RUN pip install django==3.1

COPY . .

EXPOSE 8000

# migration at  runtime 
 
CMD ["sh", "-c", "python manage.py migrate && python manage.py runserver 0.0.0.0:8000"]


