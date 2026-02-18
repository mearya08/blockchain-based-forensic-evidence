import smtplib
from datetime import datetime

from django.core.files.storage import FileSystemStorage
from django.http import HttpResponse, JsonResponse
from django.shortcuts import render

# Create your views here.
from myapp.models import *





import json
from web3 import Web3, HTTPProvider
blockchain_address = 'HTTP://127.0.0.1:7545'
web3 = Web3(HTTPProvider(blockchain_address))
web3.eth.defaultAccount = web3.eth.accounts[0]
deployed_contract_address=web3.eth.accounts[0]
compiled_contract_path = r'C:\Users\LAPTEX\PycharmProjects\forensic_evidences_using_blockchain\blockchain\build\contracts\Crowdfunding.json'
deployed_contract_addressa = web3.eth.accounts[4]








def login_get(request):
    return render(request,'login_index.html')

def login_post(request):
    username=request.POST['textfield']
    password=request.POST['textfield2']

    a=Login.objects.filter(username=username,password=password)
    if a.exists():
        b = Login.objects.get(username=username, password=password)
        request.session['lid']=b.id
        if b.type=='admin':
            return HttpResponse("<script>alert('Admin Login Successfully');window.location='/myapp/adminhome/'</script>")
        if b.type=='Court':
            return HttpResponse("<script>alert('Login Successfully');window.location='/myapp/courthome/'</script>")
        if b.type=='police':
            return HttpResponse("<script>alert('Login Successfully');window.location='/myapp/policehome/'</script>")
        else:
            return HttpResponse("<script>alert('Invalid Username or Password');window.location='/myapp/login_get/'</script>")
    else:
        return HttpResponse("<script>alert('User not found');window.location='/myapp/login_get/'</script>")



# ________________________ADMIN__________________________

def addstaff_get(request):
    return render(request,'Admin/AddStaff.html')

def addstaff_post(request):
    post=request.POST['textfield3']
    name=request.POST['textfield']
    pin=request.POST['textfield4']
    place=request.POST['textfield2']
    phone=request.POST['textfield5']
    email=request.POST['textfield6']
    gender=request.POST['RadioGroup1']
    qualification=request.POST['textfield7']
    aadharno=request.POST['textfield8']
    photo=request.FILES['fileField']

    from datetime import datetime
    dt=datetime.now().strftime('%Y%m%d-%H%M%S')+'.jpg'
    fs=FileSystemStorage()
    fs.save(dt,photo)
    path=fs.url(dt)

    l=Login()
    l.username=email
    import random
    pas=random.randint(000,999)
    l.password=str(pas)
    l.type='staff'
    l.save()

    a=Staff()
    a.name=name
    a.place=place
    a.post=post
    a.pin=pin
    a.phone=phone
    a.email=email
    a.gender=gender
    a.qualification=qualification
    a.aadhar_no=aadharno
    a.photo=path
    a.LOGIN=l
    a.save()
    return HttpResponse("<script>alert('Added Staff Successfully');window.location='/myapp/adminhome/'</script>")


def editstaff_get(request,id):
    a = Staff.objects.get(id=id)
    return render(request,'Admin/EditStaff.html',{"data":a})

def editstaff_post(request):
    post = request.POST['textfield3']
    name = request.POST['textfield']
    pin = request.POST['textfield4']
    place = request.POST['textfield2']
    phone = request.POST['textfield5']
    email = request.POST['textfield6']
    gender = request.POST['RadioGroup1']
    qualification = request.POST['textfield7']
    aadharno = request.POST['textfield8']
    id = request.POST['id']

    a = Staff.objects.get(id=id)


    if 'fileField' in request.FILES:
        photo = request.FILES['fileField']
        if photo !='':
            from datetime import datetime
            dt = datetime.now().strftime('%Y%m%d-%H%M%S') + '.jpg'
            fs = FileSystemStorage()
            fs.save(dt, photo)
            path = fs.url(dt)
            a.photo = path
            a.save()

    a.name = name
    a.place = place
    a.post = post
    a.pin = pin
    a.phone = phone
    a.email = email
    a.gender = gender
    a.qualification = qualification
    a.aadhar_no = aadharno
    a.save()
    return HttpResponse("<script>alert('Updated Staff Successfully');window.location='/myapp/viewstaff_get/'</script>")


def viewstaff_get(request):
    a=Staff.objects.all()
    return  render(request,'Admin/ViewStaff.html',{"data":a})

def viewstaff_post(request):
    search=request.POST['textfield']
    a=Staff.objects.filter(name__icontains=search)
    return  render(request,'Admin/ViewStaff.html',{"data":a})

def deletestaff(request,id):
    a = Staff.objects.get(id=id).delete()
    return HttpResponse("<script>alert('Deleted Successfully');window.location='/myapp/viewstaff_get/'</script>")

def viewpolice_get(request):
    a=PoliceStation.objects.all()
    return render(request,'Admin/ViewPolice.html',{"data":a})

def viewpolice_post(request):
    search=request.POST['textfield']
    a=PoliceStation.objects.filter(name__icontains=search)
    return render(request,'Admin/ViewPolice.html',{"data":a})

def viewcourt_get(request):
    a = Court.objects.filter(status='pending')
    return render(request,'Admin/ViewCourt.html',{"data":a})

def viewcourt_post(request):
    search=request.POST['textfield']
    a = Court.objects.filter(status='pending',name__icontains=search)
    return render(request,'Admin/ViewCourt.html',{"data":a})


def accepted(request,id):
    a = Court.objects.filter(LOGIN_id=id).update(status='accepted')
    Login.objects.filter(id=id).update(type='Court')
    return HttpResponse("<script>alert('Accepted Successfully');window.location='/myapp/viewcourt_get/'</script>")

def rejected(request,id):
    a = Court.objects.filter(LOGIN_id=id).update(status='rejected')
    Login.objects.filter(id=id).update(type='rejected')
    return HttpResponse("<script>alert('Rejected Successfully');window.location='/myapp/viewcourt_get/'</script>")


def approvedcourt_get(request):
    a=Court.objects.filter(status='accepted')
    return render(request,'Admin/ApprovedCourt.html',{"data":a})

def aprovedcourt_post(request):
    search=request.POST['textfield']
    a=Court.objects.filter(status='accepted',name__icontains=search)
    return render(request,'Admin/ApprovedCourt.html',{"data":a})

def rejectedcourt_get(request):
    a = Court.objects.filter(status='rejected')
    return render(request,'Admin/RejectedCourt.html',{"data":a})

def rejectedcourt_post(request):
    search=request.POST['textfield']
    a = Court.objects.filter(status='rejected',name__icontains=search)
    return render(request,'Admin/RejectedCourt.html',{"data":a})

def viewcrime_get(request):
    a=Crime.objects.all()
    return render(request,'Admin/ViewCrime.html',{"data":a})

def viewcrime_post(request):
    search=request.POST['textfield']
    a=Crime.objects.filter(crime_name__icontains=search)
    return render(request,'Admin/ViewCrime.html',{"data":a})

def assigncollection_get(request):
    # a=Staff.objects.all()
    assigned_staff_ids = Collection.objects.filter(status="Assigned").values_list('STAFF_id', flat=True)
    available_staff = Staff.objects.exclude(id__in=assigned_staff_ids)

    b=Crime.objects.filter(cstatus="pending")
    return render(request,'Admin/AssignCollection.html',{"data":available_staff,'data1':b})


from django.http import JsonResponse
from datetime import datetime

def assigncollection_post(request):
    staff = request.POST['select']
    crime = request.POST['select1']

    # Check if the staff is already assigned a collection
    b = Collection.objects.filter(STAFF_id=staff,CRIME__cstatus='pending')
    if b.exists():
        return JsonResponse({"status": "error", "message": "Currently not available"})

    # Check if the crime is already assigned
    d = Collection.objects.filter(CRIME_id=crime,CRIME__cstatus='pending')
    if d.exists():
        return JsonResponse({"status": "error", "message": "Case already assigned"})

    else:
        # If no assignment exists, assign the collection
        a = Collection()
        a.date = datetime.now()
        a.status = 'Assigned'
        a.STAFF_id = staff
        a.CRIME_id = crime
        a.save()
        return JsonResponse({"status": "success", "message": "Assigned Successfully"})

# def assigncollection_post(request):
#     staff=request.POST['select']
#     crime=request.POST['select1']
#
#     b = Collection.objects.filter(STAFF_id = staff)
#     if b.exists():
#         return HttpResponse("<script>alert('Currently not available');window.location='/myapp/viewcrime_get/'</script>")
#
#     d = Collection.objects.filter(CRIME_id=crime)
#     if d.exists():
#         return HttpResponse("<script>alert('Case already assigned');window.location='/myapp/viewcrime_get/'</script>")
#
#     else:
#         a=Collection()
#         a.date=datetime.now().today()
#         a.status='Assigned'
#         a.STAFF_id=staff
#         a.CRIME_id=crime
#         a.save()
#         return HttpResponse("<script>alert('Assigned Successfully');window.location='/myapp/viewcrime_get/'</script>")

def viewassignedcollection_get(request):
    a=Collection.objects.all()
    return render(request,'Admin/ViewAssignedCollection.html',{"data":a})

def viewassignedcollection_post(request):
    staff=request.POST['select']
    return HttpResponse("ok")


def assignexamination_get(request,id):
    a=Staff.objects.all()
    return render(request,'Admin/AssignExamination.html',{"data":a,"id":id})

def assignexamination_post(request):
    staff=request.POST['select']
    cid=request.POST['cid']

    a=Examination()
    a.date=datetime.now().today()
    a.status='Assigned'
    a.STAFF_id=staff
    a.COLLECTION_id=cid
    a.save()
    return HttpResponse("<script>alert('Assigned Successfully');window.location='/myapp/viewcrime_get/'</script>")


def viewassignedexamination_get(request):
    a=Examination.objects.all()
    return render(request, 'Admin/ViewAssignedExamination.html',{"data":a})

def viewassignedexamination_post(request):
    return HttpResponse("ok")

def logout(request):
    request.session['lid']=''
    return HttpResponse("<script>alert('Logout Success');window.location='/myapp/login_get/'</script>")


def viewrequest_get(request):
    a=Request.objects.filter(status='pending')
    return render(request,'Admin/ViewRequest.html',{"data":a})

def viewrequest_post(request):
    search=request.POST['textfield']
    a=Crime.objects.filter(crime_name__icontains=search)
    return render(request,'Admin/ViewCrime.html',{"data":a})

def r_accepted(request,id):
    a = Request.objects.filter(id=id).update(status='accepted')
    rr=Request.objects.get(id=id).COURT.email
    print(rr,"eeeemail")


    import smtplib
    server = smtplib.SMTP('smtp.gmail.com', 587)
    server.starttls()
    server.login("aryagireesh2002@gmail.com", "zibcnkyrqzhqidhz")  # App Password
    to = rr
    subject = "Approval Notification - Forensic Evidence Project"
    body = f"Your request has been approved by the Admin.\n\n\n- Forensic Evidence Team"

    msg = f"Subject: {subject}\n\n{body}"
    server.sendmail("s@gmail.com", to, msg)  # Disconnect from the server
    server.quit()
    # ress = Login.objects.filter(username=email).update(password=new_pass)
    return HttpResponse("<script>alert('Accepted Successfully');window.location='/myapp/viewrequest_get/'</script>")
    # else:
    #     return HttpResponse("<script>alert('check email');window.location='/myapp/login_get/'</script>")

    # return HttpResponse("<script>alert('Accepted Successfully');window.location='/myapp/viewrequest_get/'</script>")

def r_rejected(request,id):
    a = Request.objects.filter(id=id).update(status='rejected')
    return HttpResponse("<script>alert('Rejected Successfully');window.location='/myapp/viewrequest_get/'</script>")



def adminehome(request):
    return render(request,'Admin/admin_index.html')



 # ___________________COURT_____________________________________

def registercourt_get(request):
    return render(request,'Court/RegisterCourt.html')

def registercourt_post(request):
    name = request.POST['textfield']
    place = request.POST['textfield2']
    post = request.POST['textfield3']
    pin = request.POST['textfield4']
    district=request.POST['textfield5']
    phone=request.POST['textfield6']
    email=request.POST['textfield7']

    l=Login()
    l.username=email
    import random
    pas=random.randint(000,999)
    l.password=str(pas)
    l.type='pending'
    l.save()

    a=Court()
    a.name=name
    a.place=place
    a.post=post
    a.pin=pin
    a.district=district
    a.phone=phone
    a.email=email
    a.status='pending'
    a.LOGIN=l


    a.save()

    return HttpResponse("<script>alert('Registered Successfully');window.location='/myapp/login_get/'</script>")

def viewcrimerequest_get(request):
    a=Crime.objects.all()
    return render(request,'Court/ViewCrimeRequest.html',{"data":a})

def viewcrimerequest_post(request):
    search=request.POST['textfield']
    a=Crime.objects.filter(crime_name__contains=search)
    return render(request,'Court/ViewCrimeRequest.html',{"data":a})


def sendrequest(request,id):

    a=Request()
    a.date=datetime.now().today()
    a.status='pending'
    a.CRIME_id=id
    a.COURT=Court.objects.get(LOGIN_id=request.session['lid'])
    a.save()
    return HttpResponse("<script>alert('Request Sent Successfull');window.location='/myapp/courthome/'</script>")




def courthome(request):
    return render(request, 'Court/court_index.html')

def court_view_approved_request(request):
    res=Request.objects.filter(COURT__LOGIN_id=request.session['lid'],status='accepted')
    return render(request,'Court/approved request.html',{'data':res})

def court_view_approved_request_post(request):
    fromdate=request.POST['textfield']
    todate=request.POST['textfield2']
    res = Request.objects.filter(COURT__LOGIN_id=request.session['lid'],date__range=[fromdate,todate],status='accepted')
    return render(request, 'Court/approved request.html', {'data': res})

def court_view_rejected_request (request):
    res=Request.objects.filter(COURT__LOGIN_id=request.session['lid'],status='rejected')
    return render(request,'Court/rejected request.html',{'data':res})

def court_view_rejected_request_post(request):
    fromdate=request.POST['textfield']
    todate=request.POST['textfield2']
    res = Request.objects.filter(COURT__LOGIN_id=request.session['lid'],date__range=[fromdate,todate],status='rejected')
    return render(request, 'Court/rejected request.html', {'data': res})




        # ______________________POLICE______________________________


def registerpolice_get(request):
    return render(request,'Police/RegisterPolice.html')

def registerpolice_post(request):
    name = request.POST.get('name')
    place = request.POST.get('place')
    post = request.POST.get('post_office')
    pin = request.POST.get('pincode')
    district = request.POST.get('district')
    state = request.POST.get('state')
    phone = request.POST.get('phone')
    email = request.POST.get('email')
    position = request.POST.get('position')

    l=Login()
    l.username=email
    import random
    pas=random.randint(000,999)
    l.password=str(pas)
    l.type='police'
    l.save()

    a=PoliceStation()
    a.name=name
    a.place=place
    a.post=post
    a.pin=pin
    a.district=district
    a.state=state
    a.phone=phone
    a.email=email
    a.position=position
    a.LOGIN=l

    a.save()

    return HttpResponse("<script>alert('Registered Successfully');window.location='/myapp/login_get/'</script>")


def addcrime_get(request):
    return render(request,'Police/AddCrime.html')

def addcrime_post(request):
    crime_name=request.POST['textfield']
    crime_no=request.POST['textfield4']
    place=request.POST['textfield2']
    section=request.POST['textfield3']

    a=Crime()
    a.crime_no=crime_no
    a.crime_name=crime_name
    a.place=place
    a.section=section
    a.date = datetime.now().today()
    a.POLICE=PoliceStation.objects.get(LOGIN_id=request.session['lid'])

    a.save()
    return HttpResponse("<script>alert('Added Crime Successfully');window.location='/myapp/policehome/'</script>")

def policeviewcrime_get(request):
    a=Crime.objects.all()
    return render(request,'Police/PoliceViewCrime.html',{"data":a})


def policeviewcrime_post(request):
    search=request.POST['textfield']
    a=Crime.objects.filter(crime_name__contains=search)
    return render(request,'Police/PoliceViewCrime.html',{"data":a})


def policehome(request):
        return render(request, 'Police/police_index.html')




##################   FORGOT PASSWORD   #########################


def forgot_password(request):
    return render(request,"forgot_password.html")

def and_forget_password_post(request):
    email = request.POST['em_add']
    res = Login.objects.filter(username=email)
    if res.exists():
        import random
        new_pass = random.randint(0000, 9999)
        import smtplib
        server = smtplib.SMTP('smtp.gmail.com', 587)
        server.starttls()
        server.login("aryagireesh2002@gmail.com", "zibcnkyrqzhqidhz")  # App Password
        to = email
        subject = "Test Email"
        body = "Your new password is " + str(new_pass)
        msg = f"Subject: {subject}\n\n{body}"
        server.sendmail("s@gmail.com", to, msg)        # Disconnect from the server
        server.quit()
        ress = Login.objects.filter(username=email).update(password=new_pass)
        return HttpResponse(
            "<script>alert('Reset successfully');window.location='/myapp/login_get/'</script>")
    else:
        return HttpResponse(
            "<script>alert('check email');window.location='/myapp/login_get/'</script>")



###################   FLUTTER  #######################


def flut_login(request):
    uname=request.POST['uname']
    password=request.POST['password']

    a=Login.objects.filter(username=uname,password=password)
    if a.exists():
        b = Login.objects.get(username=uname, password=password)
        lid=b.id
        if b.type=='staff':
            return JsonResponse({"status":"ok",'lid':str(lid)})
        else:
            return JsonResponse({"status":"no"})
    else:
        return JsonResponse({"status": "no"})




def flut_viewprofile(request):
    lid=request.POST['lid']
    a=Staff.objects.get(LOGIN=lid)
    return JsonResponse({"status":"ok",
                        'name':a.name,
                        'place':a.place,
                        'pin': a.pin,
                        'phone':a.phone,
                        'email':a.email,
                        'gender':a.gender,
                        'aadhar_no':a.aadhar_no,
                        'qualification':a.qualification,
                        'photo':a.photo })

def flut_viewcrime(request):
    lid = request.POST['lid']
    a=Collection.objects.filter(STAFF__LOGIN=lid)
    l=[]
    for i in a:
        l.append({'id':i.CRIME.id,
                  'crime_name':i.CRIME.crime_name,
                  'place':i.CRIME.place,
                  'section':i.CRIME.section,
                  'date':i.CRIME.date,

                  'status':i.status,

                  'policename':i.CRIME.POLICE.name,
                  'policeemail':i.CRIME.POLICE.email,
                  'policephone':i.CRIME.POLICE.phone, })
    print(l)
    return JsonResponse({"status":"ok",'data':l})



def collect_and_verify_evidence(request):

    return JsonResponse({"status":"ok"})

def change_password(request):
    current_password=request.POST['current_password']
    new_password=request.POST['new_password']
    confirm_password=request.POST['confirm_password']
    lid=request.POST['lid']
    a=Login.objects.filter(id=lid,password=current_password)
    if a.exists():
        a = Login.objects.get(id=lid, password=current_password)
        if new_password==confirm_password :
            a = Login.objects.filter(id=lid).update(password=confirm_password)
            return JsonResponse({"status":"ok"})
        else :
            return JsonResponse({"status":"no"})
    else:
        return JsonResponse({"status": "no"})




#
# def upload_evidence(request):
#     lid=request.POST['lid']
#     image=request.POST['image']
#     title=request.POST['title']
#     description=request.POST['description']
#     caseid=request.POST['caseid']
#     place=request.POST['place']
#
#     from datetime import datetime
#     import base64
#     date = datetime.now().strftime('%Y%m%d-%H%M%S') + ".jpg"
#     abc = base64.b64decode(image)
#     fs=open("C:\\Users\\LAPTEX\\PycharmProjects\\forensic_evidences_using_blockchain\\media\\evidence\\"+date,"wb")
#     photopath = '/media/evidence/' + date
#     fs.write(abc)
#     fs.close()
#
#     dt = datetime.now().strftime('%Y-%m-%d')
#
#
#     time=datetime.now().time()
#     with open(compiled_contract_path)as file:
#         contract_json = json.load(file)
#         contract_abi = contract_json['abi']
#     contract = web3.eth.contract(address=deployed_contract_addressa, abi=contract_abi)
#     blocknumber = web3.eth.get_block_number()
#
#     message2 = contract.functions.addEvidence(int(lid), str(title), str(description),
#                                                  str(photopath), str(dt),str(caseid),str(time),str(place),str(blocknumber+1)
#
#                                                  ).transact({'from': web3.eth.accounts[0]})
#
#
#
#     return JsonResponse({"status": "ok"})





# import base64
# from django.http import JsonResponse
# from django.views.decorators.csrf import csrf_exempt
# from datetime import datetime
# import os
#
# def upload_evidence(request):
#     if request.method == 'POST':
#         title = request.POST.get('title')
#         description = request.POST.get('description')
#         place = request.POST.get('place')
#         encoded_file = request.POST.get('media')
#         filetype = request.POST.get('filetype', 'image')
#         lid = request.POST.get('lid')
#         caseid = request.POST.get('caseid')
#
#         extension = 'jpg' if filetype == 'image' else 'mp4'
#         filename = f"{datetime.now().strftime('%Y%m%d%H%M%S')}.{extension}"
#         filepath = os.path.join('/media', filename).replace("\\", "/")
#
#         print(filepath,'fffffffffffffffffff')
#
#         # Ensure media folder exists
#         os.makedirs('media', exist_ok=True)
#
#         dt = datetime.now().strftime('%Y-%m-%d')
#
#
#         time=datetime.now().time()
#
#         with open(compiled_contract_path)as file:
#             contract_json = json.load(file)
#             contract_abi = contract_json['abi']
#         contract = web3.eth.contract(address=deployed_contract_addressa, abi=contract_abi)
#         blocknumber = web3.eth.get_block_number()
#
#         message2 = contract.functions.addEvidence(int(lid), str(title), str(description),
#                                                      str(filepath), str(dt),str(caseid),str(time),str(place),str(blocknumber+1)
#
#                                                      ).transact({'from': web3.eth.accounts[0]})
#
#
#
#         return JsonResponse({"status": "ok"})
#
#
#     return JsonResponse({'status': 'invalid request'})

import base64
import os
import json
from datetime import datetime
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt

from web3 import Web3



@csrf_exempt
def upload_evidence(request):
    if request.method == 'POST':
        title = request.POST.get('title')
        description = request.POST.get('description')
        place = request.POST.get('place')
        encoded_file = request.POST.get('media')
        filetype = request.POST.get('filetype', 'image')
        lid = request.POST.get('lid')
        caseid = request.POST.get('caseid')
        print(caseid,lid)

        # Determine file extension
        extension = 'jpg' if filetype == 'image' else 'mp4'
        filename = f"{datetime.now().strftime('%Y%m%d%H%M%S')}.{extension}"

        # File system path (to save)
        file_save_path = os.path.join('media', filename)

        # Web path (to store or show in frontend)
        web_path = f"/media/{filename}"

        # Ensure media folder exists
        os.makedirs('media', exist_ok=True)

        # Decode and save the file
        try:
            with open(file_save_path, 'wb') as f:
                f.write(base64.b64decode(encoded_file))
        except Exception as e:
            return JsonResponse({'status': 'error', 'message': str(e)})

        dt = datetime.now().strftime('%Y-%m-%d')
        time = datetime.now().time()

        try:
            with open(compiled_contract_path) as file:
                contract_json = json.load(file)
                contract_abi = contract_json['abi']

            contract = web3.eth.contract(address=deployed_contract_addressa, abi=contract_abi)
            blocknumber = web3.eth.get_block_number()

            message2 = contract.functions.addEvidence(
                int(lid),
                str(title),
                str(description),
                str(web_path),  # Store web-accessible path in blockchain
                str(dt),
                str(caseid),
                str(time),
                str(place),
                str(blocknumber + 1)
            ).transact({'from': web3.eth.accounts[0]})

        except Exception as e:
            return JsonResponse({'status': 'error', 'message': 'Blockchain error: ' + str(e)})

        return JsonResponse({"status": "ok", "filepath": web_path})

    return JsonResponse({'status': 'invalid request'})




def staff_view_evidence(request):
    lid=request.POST['lid']
    cid=request.POST['cid']


    print("caseid",cid)
    print(lid)
    print(cid,"cccccccccccccccc")
    with open(compiled_contract_path) as file:
        contract_json = json.load(file)  # load contract info as JSON
        contract_abi = contract_json['abi']  # fetch contract's abi - necessary to call its functions
    contract = web3.eth.contract(address=deployed_contract_addressa, abi=contract_abi)
    blocknumber = web3.eth.get_block_number()
    l = []
    for i in range(blocknumber,0 , -1):
        a = web3.eth.get_transaction_by_block(i, 0)
        try:
            decoded_input = contract.decode_function_input(a['input'])
            print(decoded_input[1])
            c = decoded_input[1]

            print(c['caseida'],"caseida")
            if str(c['caseida'])== str(cid):
                crime=Crime.objects.filter(id=c['caseida'])
                print(crime,'cccccccccccc')
                print(c['caseida'],'hhhhhh')
                if crime.exists():
                    print("crime exists")
                    print(c)
                    print(lid,"lid")
                    if str(c['lida']) == str(lid):
                        print(lid)
                        print(cid)
                        print(c['lida'],'kkk')
                        l.append({'lida': c['lida'],
                                  'titlea': c['titlea'],
                                  'descriptiona': c['descriptiona'],
                                  'filenamea': c['filenamea'],
                                  'date_entrya': c['date_entrya'],
                                  'caseida': c['caseida'],
                                  'timea': c['timea'],
                                  'placea': c['placea'],

                                  })


        except Exception as e:
            print(e,'eeeeeeee')
            pass
    print(l)
    return JsonResponse({"status": "ok","data":l})




def court_view_evidance(request, id):
    print(id)
    with open(compiled_contract_path) as file:
        contract_json = json.load(file)  # load contract info as JSON
        contract_abi = contract_json['abi']  # fetch contract's abi - necessary to call its functions
    contract = web3.eth.contract(address=deployed_contract_addressa, abi=contract_abi)
    blocknumber = web3.eth.get_block_number()
    l = []
    for i in range(blocknumber, 0, -1):
        a = web3.eth.get_transaction_by_block(i, 0)
        try:
            decoded_input = contract.decode_function_input(a['input'])
            print(decoded_input[1])
            c = decoded_input[1]
            if str(c['caseida']) == str(id):
                crime = Crime.objects.filter(id=c['caseida'])
                print(crime, 'cccccccccccc')
                print(c['caseida'], 'hhhhhh')
                if crime.exists():
                    print(c)
                    print(c['lida'], 'kkk')
                    l.append({'lida': c['lida'],
                              'titlea': c['titlea'],
                              'descriptiona': c['descriptiona'],
                              'filenamea': c['filenamea'],
                              'date_entrya': c['date_entrya'],
                              'caseida': c['caseida'],
                              'timea': c['timea'],
                              'placea': c['placea'],

                              })
        except Exception as e:
            print(e, 'eeeeeeee')
            pass
    return render(request, 'court/view evidence.html', {"data": l})



def flutter_forgot_password(request):
    email = request.POST['uname']
    res = Login.objects.filter(username=email)
    if res.exists():
        import random
        new_pass = random.randint(0000, 9999)
        import smtplib
        server = smtplib.SMTP('smtp.gmail.com', 587)
        server.starttls()
        server.login("nandhugiri2025@gmail.com", "gcortapskrtmpylg")  # App Password
        to = email
        subject = "Test Email"
        body = "Your new password is " + str(new_pass)
        msg = f"Subject: {subject}\n\n{body}"
        server.sendmail("s@gmail.com", to, msg)        # Disconnect from the server
        server.quit()
        ress = Login.objects.filter(username=email).update(password=new_pass)
        return JsonResponse({'status': 'ok'})
    else:
        return JsonResponse({'status': 'ok'})



def staff_case_close(request):
    id=request.POST["id"]
    a=Collection.objects.get(CRIME_id=id)
    a.status="Closed"
    a.save()
    Crime.objects.filter(id=id).update(cstatus='completed')
    return JsonResponse({'status': 'ok'})






