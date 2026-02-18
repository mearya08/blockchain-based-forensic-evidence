from django.contrib import admin
from django.urls import path, include
from myapp import views

urlpatterns = [

    path('login_get/',views.login_get),
    path('login_post/',views.login_post),

    # ____________ADMIN__________________


    path('addstaff_get/',views.addstaff_get),
    path('addstaff_post/',views.addstaff_post),

    path('editstaff_get/<id>',views.editstaff_get),
    path('editstaff_post/',views.editstaff_post),

    path('viewstaff_get/',views.viewstaff_get),
    path('viewstaff_post/',views.viewstaff_post),

    path('deletestaff/<id>',views.deletestaff),

    path('viewpolice_get/', views.viewpolice_get),
    path('viewpolice_post/', views.viewpolice_post),

    path('viewcourt_get/', views.viewcourt_get),
    path('viewcourt_post/', views.viewcourt_post),

    path('approvedcourt_get/', views.approvedcourt_get),
    path('aprovedcourt_post/', views.aprovedcourt_post),

    path('rejectedcourt_get/', views.rejectedcourt_get),
    path('rejectedcourt_post/', views.rejectedcourt_post),

    path('viewcrime_get/',views.viewcrime_get),
    path('viewcrime_post/',views.viewcrime_post),

    path('assigncollection_get/',views.assigncollection_get),
    path('assigncollection_post/',views.assigncollection_post),

    path('viewassignedcollection_get/',views.viewassignedcollection_get),
    path('viewassignedcollection_post/',views.viewassignedcollection_post),

    path('assignexamination_get/<id>',views.assignexamination_get),
    path('assignexamination_post/',views.assignexamination_post),

    path('viewassignedexamination_get/',views.viewassignedexamination_get),
    path('viewassignedexamination_post/',views.viewassignedexamination_post),

    path('accepted/<id>',views.accepted),
    path('rejected/<id>',views.rejected),

    path('viewrequest_get/',views.viewrequest_get),
    path('viewrequest_post/',views.viewrequest_post),

    path('r_accepted/<id>', views.r_accepted),
    path('r_rejected/<id>', views.r_rejected),

    path('adminhome/',views.adminehome),
    path('logout/',views.logout),

    # _____________________COURT__________________________________

    path('registercourt_get/',views.registercourt_get),
    path('registercourt_post/',views.registercourt_post),

    path('viewcrimerequest_get/',views.viewcrimerequest_get),
    path('viewcrimerequest_post/',views.viewcrimerequest_post),

    path('sendrequest/<id>',views.sendrequest),

    path('courthome/', views.courthome),

    path('court_view_approved_request/',views.court_view_approved_request),
    path('court_view_approved_request_post/',views.court_view_approved_request_post),
    path('court_view_rejected_request/',views.court_view_rejected_request),
    path('court_view_rejected_request_post/',views.court_view_rejected_request_post),





    # _______________________POLICE______________________________


    path('registerpolice_get/', views.registerpolice_get),
    path('registerpolice_post/', views.registerpolice_post),

    path('addcrime_get/', views.addcrime_get),
    path('addcrime_post/', views.addcrime_post),

    path('policeviewcrime_get/', views.policeviewcrime_get),
    path('policeviewcrime_post/', views.policeviewcrime_post),



    path('policehome/', views.policehome),



    ####################   FORGET PASSWORD ##############

    path('forgot_password/',views.forgot_password),
    path('and_forget_password_post/',views.and_forget_password_post),



    ##################### FLUTTER  ############

    path('flut_login/', views.flut_login),
    path('flut_viewprofile/',views.flut_viewprofile),
    path('flut_viewcrime/',views.flut_viewcrime),
    path('collect_and_verify_evidence/',views.collect_and_verify_evidence),
    path('change_password/',views.change_password),

    path('flutter_forgot_password/',views.flutter_forgot_password),
    path('staff_case_close/',views.staff_case_close),



    ################### BLOCKCHAIN  ###################

    path('upload_evidence/',views.upload_evidence),
    path('staff_view_evidence/',views.staff_view_evidence),

    path('court_view_evidance/<id>',views.court_view_evidance),
]
