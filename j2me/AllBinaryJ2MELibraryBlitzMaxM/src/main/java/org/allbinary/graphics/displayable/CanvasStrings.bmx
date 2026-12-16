' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses BasicArrayListUtil BasicArrayList

Type CanvasStrings Extends JObject
    Field CONSTRUCTOR_t:String
    Field PAUSE:String
    Field UN_PAUSE:String
    Field SET_FULL_SCREEN_MODE:String
    Field SIZE_CHANGED:String
    Field SCALED_IMAGES:String
    Field PAINT:String
    Field ON_DISPLAY_CHANGE_EVENT:String
    Field UPDATE_MEASUREMENT:String
    Field FD_WIDTH:String
    Field FD_HEIGHT:String
    Field EMPTY_CHILD_NAME_LIST:BasicArrayList
    Field ABOUT:String
    Field OPTIONS:String
    Field FONT_ATLAS:String
    Field OBJ_MODEL:String
    Field MD2_MODEL:String
    Field _PNG:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CanvasStrings()
        Self.CONSTRUCTOR_t = "MyCanvas::MyCanvas"
        Self.PAUSE = "MyCanvas::pause"
        Self.UN_PAUSE = "MyCanvas::unPause"
        Self.SET_FULL_SCREEN_MODE = "setFullScreenMode"
        Self.SIZE_CHANGED = "sizeChanged"
        Self.SCALED_IMAGES = "scaledImages"
        Self.PAINT = "paint"
        Self.ON_DISPLAY_CHANGE_EVENT = "onDisplayChangeEvent"
        Self.UPDATE_MEASUREMENT = "updateMeasurement"
        Self.FD_WIDTH = " font/display width: "
        Self.FD_HEIGHT = " font/display height: "
        Self.EMPTY_CHILD_NAME_LIST = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Self.ABOUT = "About"
        Self.OPTIONS = "Options"
        Self.FONT_ATLAS = "/font.png"
        Self.OBJ_MODEL = "_obj"
        Self.MD2_MODEL = "_md2"
        Self._PNG = ".png"
    End Method

    Method jinit_CanvasStrings:CanvasStrings()
        Self.jfields_CanvasStrings()
        Return Self
    End Method
End Type

Type CanvasStrings_S
    Global jinst:CanvasStrings_S
    Field instance:CanvasStrings

    Function jc:CanvasStrings_S()
        If jinst = Null Then
            jinst = New CanvasStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CanvasStrings.jinit_CanvasStrings()
    End Method
    

    Function getInstance:CanvasStrings()
        Return CanvasStrings_S.jc().instance
    End Function
End Type

