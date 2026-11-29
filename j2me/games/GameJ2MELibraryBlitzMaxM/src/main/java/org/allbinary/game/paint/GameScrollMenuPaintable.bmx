' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses BasicGameDemoPaintable ColorChangeListener ColorChangeEventHandler Paintable BasicColor AllBinaryEventObject MainGameDemoStatePaintable FormPaintable ScrollSelectionForm ABTextItem ABStringComponent

Type GameScrollMenuPaintable Extends BasicGameDemoPaintable Implements ColorChangeListener
    

    Method jinit_GameScrollMenuPaintable:GameScrollMenuPaintable(mainDemoStatePaintable:Paintable, ownershipPaintable:Paintable, helpPaintableInterface:Paintable, basicColor_l:BasicColor)
        Self.jinit_BasicGameDemoPaintable(mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface)
        Self.setColor(basicColor_l)
        ColorChangeEventHandler_S.getInstance().addListenerInterface(Self)
        Return Self
    End Method
    

    Method setState(state:Int)
        Self.setCurrentStatePaintable(Self.getMainDemoStatePaintable())
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
    End Method
    

    Method setColor(basicColor_l:BasicColor)
        Local mainGameDemoStatePaintable_l:MainGameDemoStatePaintable = MainGameDemoStatePaintable(Self.getMainDemoStatePaintable())
        Local formPaintable_l:FormPaintable = FormPaintable(mainGameDemoStatePaintable_l.getMenuPaintableInterface())
        Local scrollSelectionForm_l:ScrollSelectionForm = ScrollSelectionForm(formPaintable_l.getForm())
        mainGameDemoStatePaintable_l.getOwnershipPaintableInterface().setBasicColorP(basicColor_l)
        scrollSelectionForm_l.setButtonBasicColor(basicColor_l)
        Local item:ABTextItem
        Local stringComponent:ABStringComponent
        If 1 Then
            Local index:Int = scrollSelectionForm_l.size() - 1
            #jl1
            While index >= 0
            item = ABTextItem(scrollSelectionForm_l.get(index))
            stringComponent = item.getLabelStringComponent()
            If stringComponent <> Null Then
                stringComponent.setForegroundBasicColor(basicColor_l)
            End If
                index :- 1
            Wend
        End If
    End Method
End Type

Type GameScrollMenuPaintable_S
    Global jinst:GameScrollMenuPaintable_S

    Function jc:GameScrollMenuPaintable_S()
        If jinst = Null Then
            jinst = New GameScrollMenuPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

