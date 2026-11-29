' Generated Code Do Not Modify
' package org.allbinary.logic.visual.media
' juses

Type MediaTypeData Extends JObject
    Field RESIZABLE_MEDIA:String
    Field NOT_RESIZABLE_MEDIA:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MediaTypeData()
        Self.RESIZABLE_MEDIA = "RESIZABLE_MEDIA"
        Self.NOT_RESIZABLE_MEDIA = "NOT_RESIZABLE_MEDIA"
    End Method
    

    Method jinit_MediaTypeData:MediaTypeData()
        Self.jfields_MediaTypeData()
        Return Self
    End Method
End Type

Type MediaTypeData_S
    Global jinst:MediaTypeData_S
    Field instance:MediaTypeData

    Function jc:MediaTypeData_S()
        If jinst = Null Then
            jinst = New MediaTypeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MediaTypeData.jinit_MediaTypeData()
    End Method
    

    Function getInstance:MediaTypeData()
        Return MediaTypeData_S.jc().instance
    End Function
End Type

