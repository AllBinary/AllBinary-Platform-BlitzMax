' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses BasicColorFactory BasicColor GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameCanvas

Type ColorFromEventUtil Extends JObject
    Field YELLOW_ColorFromEventUtil:BasicColor
    Field COLOR_INT:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorFromEventUtil()
        Self.YELLOW_ColorFromEventUtil = BasicColorFactory_S.getInstance().YELLOW
        Self.COLOR_INT = Self.YELLOW_ColorFromEventUtil.intValue()
    End Method

    Method jinit_ColorFromEventUtil:ColorFromEventUtil()
        Self.jfields_ColorFromEventUtil()
        Return Self
    End Method
    

    Method getForegroundColor:BasicColor(gameCanvasInterface:AllBinaryGameCanvas)
        Local color:BasicColor = Self.YELLOW_ColorFromEventUtil
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(gameCanvasInterface.getLayerManager())
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        If geographicMapInterface <> Null Then
            Local foregroundBasicColor:BasicColor = geographicMapInterface.getForegroundBasicColor()
            color = foregroundBasicColor
        End If
        Return color
    End Method
End Type

Type ColorFromEventUtil_S
    Global jinst:ColorFromEventUtil_S
    Field instance:ColorFromEventUtil

    Function jc:ColorFromEventUtil_S()
        If jinst = Null Then
            jinst = New ColorFromEventUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorFromEventUtil.jinit_ColorFromEventUtil()
    End Method
    

    Function getInstance:ColorFromEventUtil()
        Return ColorFromEventUtil_S.jc().instance
    End Function
End Type

