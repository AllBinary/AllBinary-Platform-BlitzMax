' Generated Code Do Not Modify
' package org.allbinary.audio
' juses

Type AudioContentTypeData Extends JObject
    Field name_AudioContentTypeData:String
    

    Method jinit_AudioContentTypeData:AudioContentTypeData(name:String)
        Self.name_AudioContentTypeData = name
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_AudioContentTypeData
    End Method
End Type

Type AudioContentTypeData_S
    Global jinst:AudioContentTypeData_S

    Function jc:AudioContentTypeData_S()
        If jinst = Null Then
            jinst = New AudioContentTypeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

