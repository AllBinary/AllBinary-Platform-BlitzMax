' Generated Code Do Not Modify
' package org.allbinary.graphics.canvas.transition.progress
' juses NullUtil AndroidBasicTitleProgressBar StringUtil BasicColorFactory ProgressCanvas NullPaintable PaintableInterface

Type ProgressCanvasFactory Extends JObject

    Method jinit_ProgressCanvasFactory:ProgressCanvasFactory()
        Return Self
    End Method
End Type

Type ProgressCanvasFactory_S
    Global jinst:ProgressCanvasFactory_S
    Field PROGRESS_FORM_SCREEN:Object

    Function jc:ProgressCanvasFactory_S()
        If jinst = Null Then
            jinst = New ProgressCanvasFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PROGRESS_FORM_SCREEN = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:ProgressCanvas()
        If ProgressCanvasFactory_S.jc().PROGRESS_FORM_SCREEN = NullUtil_S.getInstance().NULL_OBJECT Then
            ProgressCanvasFactory_S.jc().PROGRESS_FORM_SCREEN = New AndroidBasicTitleProgressBar.jinit_AndroidBasicTitleProgressBar(StringUtil_S.getInstance().EMPTY_STRING, BasicColorFactory_S.getInstance().BLACK, BasicColorFactory_S.getInstance().WHITE)
        End If
        Return ProgressCanvas(ProgressCanvasFactory_S.jc().PROGRESS_FORM_SCREEN)
    End Function
    

    Function getLazyInstance:PaintableInterface()
        Return NullPaintable_S.getInstance()
    End Function
End Type

