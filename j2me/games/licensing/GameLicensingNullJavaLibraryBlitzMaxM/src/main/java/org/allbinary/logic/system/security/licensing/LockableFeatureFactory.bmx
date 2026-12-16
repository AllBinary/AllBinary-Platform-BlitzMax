' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses BasicArrayListD BasicArrayList

Type LockableFeatureFactory Extends JObject
    Field list_LockableFeatureFactory_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LockableFeatureFactory()
        Self.list_LockableFeatureFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_LockableFeatureFactory:LockableFeatureFactory()
        Self.jfields_LockableFeatureFactory()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_LockableFeatureFactory_t
    End Method
End Type

Type LockableFeatureFactory_S
    Global jinst:LockableFeatureFactory_S
    Field instance:LockableFeatureFactory

    Function jc:LockableFeatureFactory_S()
        If jinst = Null Then
            jinst = New LockableFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LockableFeatureFactory.jinit_LockableFeatureFactory()
    End Method
    

    Function getInstance:LockableFeatureFactory()
        Return LockableFeatureFactory_S.jc().instance
    End Function
End Type

