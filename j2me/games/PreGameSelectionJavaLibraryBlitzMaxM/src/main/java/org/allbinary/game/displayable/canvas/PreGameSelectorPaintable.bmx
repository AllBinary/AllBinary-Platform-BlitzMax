' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses InitUpdatePaintable CanvasDrawLineString PreGameScrollSelectionForm DisplayInfoSingleton BasicColorFactory Graphics

Type PreGameSelectorPaintable Extends InitUpdatePaintable
    Field title_PreGameSelectorPaintable:String
    Field canvasDrawLineString_PreGameSelectorPaintable_t:CanvasDrawLineString
    Field preGameScrollSelectionForm_PreGameSelectorPaintable_t:PreGameScrollSelectionForm
    

    Method jinit_PreGameSelectorPaintable:PreGameSelectorPaintable(title:String, preGameScrollSelectionForm_l:PreGameScrollSelectionForm)
        Self.jinit_InitUpdatePaintable()
        Self.title_PreGameSelectorPaintable = title
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        Self.canvasDrawLineString_PreGameSelectorPaintable_t = New CanvasDrawLineString.jinit_CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0)
        Self.preGameScrollSelectionForm_PreGameSelectorPaintable_t = preGameScrollSelectionForm_l
        Return Self
    End Method
    

    Method update()
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton(DisplayInfoSingleton_S.getInstance())
        Self.canvasDrawLineString_PreGameSelectorPaintable_t = New CanvasDrawLineString.jinit_CanvasDrawLineString(displayInfo.getLastHalfWidth(), 0)
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.setColor(BasicColorFactory_S.getInstance().WHITE.intValue())
        Self.canvasDrawLineString_PreGameSelectorPaintable_t.paint(graphics_l, Self.title_PreGameSelectorPaintable, 0)
        Self.getPreGameSelectionForm().paint(graphics_l)
    End Method
    

    Method getPreGameSelectionForm:PreGameScrollSelectionForm()
        Return Self.preGameScrollSelectionForm_PreGameSelectorPaintable_t
    End Method
End Type

Type PreGameSelectorPaintable_S
    Global jinst:PreGameSelectorPaintable_S

    Function jc:PreGameSelectorPaintable_S()
        If jinst = Null Then
            jinst = New PreGameSelectorPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

