' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses ProcessPaintable InputMappingInterface BasicColor

Type TouchButtonsPaintableCompositeFactory Extends JObject

    Method jinit_TouchButtonsPaintableCompositeFactory:TouchButtonsPaintableCompositeFactory()
        Return Self
    End Method
End Type

Type TouchButtonsPaintableCompositeFactory_S
    Global jinst:TouchButtonsPaintableCompositeFactory_S

    Function jc:TouchButtonsPaintableCompositeFactory_S()
        If jinst = Null Then
            jinst = New TouchButtonsPaintableCompositeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ProcessPaintable(inputMappingInterface_l:InputMappingInterface, basicColor_l:BasicColor)
        Return New ProcessPaintable.jinit_ProcessPaintable()
    End Function
End Type

