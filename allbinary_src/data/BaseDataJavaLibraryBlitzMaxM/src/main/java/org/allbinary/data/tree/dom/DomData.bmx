' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses

Type DomData Extends JObject
    

    Method jinit_DomData:DomData()
        Return Self
    End Method
End Type

Type DomData_S
    Global jinst:DomData_S
    Field ID:String
    Field CHILD:String
    Field NAME:String
    Field VALUE:String
    Field INDEX:String

    Function jc:DomData_S()
        If jinst = Null Then
            jinst = New DomData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ID = "id"
        Self.CHILD = "child"
        Self.NAME = "name"
        Self.VALUE = "value"
        Self.INDEX = "index"
    End Method
End Type

