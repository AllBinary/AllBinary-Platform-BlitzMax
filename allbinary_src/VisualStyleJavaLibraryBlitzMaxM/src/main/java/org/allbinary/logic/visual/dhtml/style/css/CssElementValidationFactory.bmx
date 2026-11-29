' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css
' juses CssElementValidation ValidationInterface Node Exception

Type CssElementValidationFactory Extends JObject
    

    Method jinit_CssElementValidationFactory:CssElementValidationFactory()
        Return Self
    End Method
End Type

Type CssElementValidationFactory_S
    Global jinst:CssElementValidationFactory_S

    Function jc:CssElementValidationFactory_S()
        If jinst = Null Then
            jinst = New CssElementValidationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ValidationInterface(node_l:Node)
        Return ValidationInterface(New CssElementValidation.jinit_CssElementValidation(node_l))
    End Function
End Type

