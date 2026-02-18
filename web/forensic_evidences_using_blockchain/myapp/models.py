from django.db import models

# Create your models here.


class Login(models.Model):
    username=models.CharField(max_length=100)
    password=models.CharField(max_length=100)
    type=models.CharField(max_length=100)

class PoliceStation(models.Model):
    name=models.CharField(max_length=100)
    place=models.CharField(max_length=100)
    post=models.CharField(max_length=100)
    pin=models.CharField(max_length=100)
    district=models.CharField(max_length=100)
    state=models.CharField(max_length=100)
    phone=models.BigIntegerField()
    email=models.CharField(max_length=100)
    position=models.CharField(max_length=100)
    LOGIN=models.ForeignKey(Login,on_delete=models.CASCADE)

class Staff(models.Model):
    name=models.CharField(max_length=100)
    place=models.CharField(max_length=100)
    post=models.CharField(max_length=100)
    pin=models.CharField(max_length=100)
    phone=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    gender=models.CharField(max_length=100)
    aadhar_no=models.CharField(max_length=100)
    qualification=models.CharField(max_length=100)
    photo=models.CharField(max_length=250)

    LOGIN = models.ForeignKey(Login, on_delete=models.CASCADE)

class Court(models.Model):
    name = models.CharField(max_length=100)
    place = models.CharField(max_length=100)
    post = models.CharField(max_length=100)
    pin = models.CharField(max_length=100)
    district = models.CharField(max_length=100)
    phone=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    status=models.CharField(max_length=100)
    LOGIN = models.ForeignKey(Login, on_delete=models.CASCADE)

class Crime(models.Model):
    crime_no=models.CharField(max_length=15,default='')
    crime_name= models.CharField(max_length=100)
    place= models.CharField(max_length=100)
    section= models.CharField(max_length=100)
    date = models.DateField()
    cstatus=models.CharField(max_length=100,default="pending")
    POLICE = models.ForeignKey(PoliceStation,on_delete=models.CASCADE)

class Collection(models.Model):
    date= models.DateField()
    status= models.CharField(max_length=100)
    STAFF = models.ForeignKey(Staff, on_delete=models.CASCADE)
    CRIME = models.ForeignKey(Crime, on_delete=models.CASCADE, default=1)

class Examination(models.Model):
    date = models.DateField()
    status = models.CharField(max_length=100)
    STAFF = models.ForeignKey(Staff, on_delete=models.CASCADE)
    COLLECTION = models.ForeignKey(Collection, on_delete=models.CASCADE)

class Evidence(models.Model):
    photo = models.CharField(max_length=250)
    description = models.CharField(max_length=250)
    CRIME = models.ForeignKey(Crime, on_delete=models.CASCADE)

class Report(models.Model):
    date = models.DateField()
    status = models.CharField(max_length=100)
    report = models.CharField(max_length=100)
    EVIDENCE = models.ForeignKey(Evidence, on_delete=models.CASCADE)

class Request(models.Model):
    date = models.DateField()
    status = models.CharField(max_length=100)
    CRIME = models.ForeignKey(Crime, on_delete=models.CASCADE)
    COURT = models.ForeignKey(Court, on_delete=models.CASCADE)










