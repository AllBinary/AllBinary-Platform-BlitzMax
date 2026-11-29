' Generated Code Do Not Modify
' package org.osgi.framework
' juses NullServiceReference

Type NullServiceReferenceFactory Extends JObject
    Field NULL_SERVICE_REFERENCE:NullServiceReference

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullServiceReferenceFactory()
        Self.NULL_SERVICE_REFERENCE = New NullServiceReference.jinit_NullServiceReference()
    End Method

    Method jinit_NullServiceReferenceFactory:NullServiceReferenceFactory()
        Self.jfields_NullServiceReferenceFactory()
        Return Self
    End Method
End Type

Type NullServiceReferenceFactory_S
    Global jinst:NullServiceReferenceFactory_S
    Field instance:NullServiceReferenceFactory

    Function jc:NullServiceReferenceFactory_S()
        If jinst = Null Then
            jinst = New NullServiceReferenceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullServiceReferenceFactory.jinit_NullServiceReferenceFactory()
    End Method
    

    Function getInstance:NullServiceReferenceFactory()
        Return NullServiceReferenceFactory_S.jc().instance
    End Function
End Type

