' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property.font
' juses

Type FontFamilyData Extends JObject
    Field NAME:String
    Field VALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FontFamilyData()
        Self.NAME = "FONT_FAMILY_NAME"
        Self.VALUE = "font-family"
    End Method
    

    Method jinit_FontFamilyData:FontFamilyData()
        Self.jfields_FontFamilyData()
        Return Self
    End Method
End Type

Type FontFamilyData_S
    Global jinst:FontFamilyData_S
    Field instance:FontFamilyData

    Function jc:FontFamilyData_S()
        If jinst = Null Then
            jinst = New FontFamilyData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FontFamilyData.jinit_FontFamilyData()
    End Method
    

    Function getInstance:FontFamilyData()
        Return FontFamilyData_S.jc().instance
    End Function
End Type

