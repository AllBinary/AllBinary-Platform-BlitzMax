' Generated Code Do Not Modify
' package org.allbinary.android
' juses LogUtil ResourceUtil Context ActivityManager JList ActivityManager_RunningServiceInfo ComponentName

Type AndroidServicesUtil Extends JObject
    Field logUtil_t:LogUtil
    Field resourceUtil_AndroidServicesUtil_t:ResourceUtil
    Field SERVICE_LIMIT_MAX_AndroidServicesUtil:Int
    Field IS_SERVICE_RUNNING_AndroidServicesUtil:String
    Field SERVICE_NOT_FOUND_RUNNING_AndroidServicesUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidServicesUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.resourceUtil_AndroidServicesUtil_t = ResourceUtil_S.getInstance()
        Self.SERVICE_LIMIT_MAX_AndroidServicesUtil = 1000
        Self.IS_SERVICE_RUNNING_AndroidServicesUtil = "isServiceRunning"
        Self.SERVICE_NOT_FOUND_RUNNING_AndroidServicesUtil = "Service not found Running: "
    End Method

    Method jinit_AndroidServicesUtil:AndroidServicesUtil()
        Self.jfields_AndroidServicesUtil()
        Return Self
    End Method
    

    Method isServiceRunning:Int(name:String)
        Local activityManager_l:ActivityManager = ActivityManager(Self.resourceUtil_AndroidServicesUtil_t.getContext().getSystemService(Context_S.jc().ACTIVITY_SERVICE))
        Local runningServicesList:JList = activityManager_l.getRunningServices(Self.SERVICE_LIMIT_MAX_AndroidServicesUtil)
        Local runningServiceInfo_l:ActivityManager_RunningServiceInfo
        Local serviceComponent:ComponentName
        Local serviceName:String = ""
        Local size:Int = runningServicesList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            runningServiceInfo_l = runningServicesList.get(index)
            serviceComponent = runningServiceInfo_l.service
            serviceName = serviceComponent.toString()
            If JR.indexOf(serviceName, name) >= 0 Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Self.logUtil_t.putF(Self.SERVICE_NOT_FOUND_RUNNING_AndroidServicesUtil + name, Self, Self.IS_SERVICE_RUNNING_AndroidServicesUtil)
        Return False
    End Method
End Type

Type AndroidServicesUtil_S
    Global jinst:AndroidServicesUtil_S
    Field instance:AndroidServicesUtil

    Function jc:AndroidServicesUtil_S()
        If jinst = Null Then
            jinst = New AndroidServicesUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AndroidServicesUtil.jinit_AndroidServicesUtil()
    End Method
    

    Function getInstance:AndroidServicesUtil()
        Return AndroidServicesUtil_S.jc().instance
    End Function
End Type

