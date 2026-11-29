' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses StatePaintable

Type StatePaintableFactory Extends JObject

    Method jinit_StatePaintableFactory:StatePaintableFactory()
        Return Self
    End Method
End Type

Type StatePaintableFactory_S
    Global jinst:StatePaintableFactory_S
    Field instance:StatePaintable

    Function jc:StatePaintableFactory_S()
        If jinst = Null Then
            jinst = New StatePaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StatePaintable.jinit_StatePaintable()
    End Method
    

    Function getInstance:StatePaintable()
        Return StatePaintableFactory_S.jc().instance
    End Function
End Type

