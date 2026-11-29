' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses OperatingSystemFactory GenericOperatingSystem ColorFillPaintable OverScanColorFillPaintable ColorFillBasePaintable BasicColor

Type ColorFillPaintableFactory Extends JObject

    Method jinit_ColorFillPaintableFactory:ColorFillPaintableFactory()
        Return Self
    End Method
    

    Method getInstance:ColorFillBasePaintable(basicColor_l:BasicColor, forThreedCanvas:Int)
        Local operatingSystem:GenericOperatingSystem = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
        If operatingSystem.isOverScan() Then
            Return New OverScanColorFillPaintable.jinit_OverScanColorFillPaintable(basicColor_l)
        Else
            Return New ColorFillPaintable.jinit_ColorFillPaintable(basicColor_l)
        End If
        Return Null
    End Method
End Type

Type ColorFillPaintableFactory_S
    Global jinst:ColorFillPaintableFactory_S
    Field instance:ColorFillPaintableFactory

    Function jc:ColorFillPaintableFactory_S()
        If jinst = Null Then
            jinst = New ColorFillPaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorFillPaintableFactory.jinit_ColorFillPaintableFactory()
    End Method
    

    Function getInstance:ColorFillPaintableFactory()
        Return ColorFillPaintableFactory_S.jc().instance
    End Function
End Type

