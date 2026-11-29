' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses

Type GenericProfileDataWorkerData Extends JObject
    

    Method jinit_GenericProfileDataWorkerData:GenericProfileDataWorkerData()
        Return Self
    End Method
End Type

Type GenericProfileDataWorkerData_S
    Global jinst:GenericProfileDataWorkerData_S
    Field NAME:String

    Function jc:GenericProfileDataWorkerData_S()
        If jinst = Null Then
            jinst = New GenericProfileDataWorkerData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_PROFILE_DATA_WORKER_NAME"
    End Method
End Type

