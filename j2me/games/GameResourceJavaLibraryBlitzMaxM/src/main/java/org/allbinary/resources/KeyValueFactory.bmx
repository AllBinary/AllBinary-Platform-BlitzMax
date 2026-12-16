' Generated Code Do Not Modify
' package org.allbinary.resources
' juses StdUtil ABHashtable

Type KeyValueFactory Extends JObject
    Field MAP_t:ABHashtable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyValueFactory()
        Self.MAP_t = StdUtil_S.getInstance().createHashtable()
    End Method

    Method jinit_KeyValueFactory:KeyValueFactory()
        Self.jfields_KeyValueFactory()
        Return Self
    End Method
    

    Method get:String(key:String)
        If (Not Self.MAP_t.containsKey(key)) Then
            Return key
        End If
        Return String(Self.MAP_t.get(key))
    End Method
End Type

Type KeyValueFactory_S
    Global jinst:KeyValueFactory_S
    Field instance:KeyValueFactory

    Function jc:KeyValueFactory_S()
        If jinst = Null Then
            jinst = New KeyValueFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New KeyValueFactory.jinit_KeyValueFactory()
    End Method
    

    Function getInstance:KeyValueFactory()
        Return KeyValueFactory_S.jc().instance
    End Function
End Type

