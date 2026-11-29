' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses

Type AbIOSystem Extends JObject
    Field type__AbIOSystem:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbIOSystem()
        Self.type__AbIOSystem = "java.io"
    End Method

    Method jinit_AbIOSystem:AbIOSystem()
        Self.jfields_AbIOSystem()
        Return Self
    End Method
    

    Method getType:String()
        Return Self.type__AbIOSystem
    End Method
    

    Method isType:Int(type_:String)
        If (Self.type__AbIOSystem).Compare(type_) = 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type AbIOSystem_S
    Global jinst:AbIOSystem_S
    Field instance:AbIOSystem

    Function jc:AbIOSystem_S()
        If jinst = Null Then
            jinst = New AbIOSystem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbIOSystem.jinit_AbIOSystem()
    End Method
    

    Function getInstance:AbIOSystem()
        Return AbIOSystem_S.jc().instance
    End Function
End Type

