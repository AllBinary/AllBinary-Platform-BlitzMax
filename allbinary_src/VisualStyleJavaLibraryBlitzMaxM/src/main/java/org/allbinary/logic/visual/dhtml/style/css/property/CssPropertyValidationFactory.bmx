' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property
' juses FontFamilyValidation ValidationInterface Node Exception

Type CssPropertyValidationFactory Extends JObject
    

    Method jinit_CssPropertyValidationFactory:CssPropertyValidationFactory()
        Return Self
    End Method
End Type

Type CssPropertyValidationFactory_S
    Global jinst:CssPropertyValidationFactory_S

    Function jc:CssPropertyValidationFactory_S()
        If jinst = Null Then
            jinst = New CssPropertyValidationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ValidationInterface(node_l:Node)
        Return ValidationInterface(New FontFamilyValidation.jinit_FontFamilyValidation(node_l))
    End Function
End Type

