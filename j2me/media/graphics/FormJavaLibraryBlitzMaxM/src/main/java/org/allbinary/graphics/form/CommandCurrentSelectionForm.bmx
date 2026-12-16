' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ScrollCurrentSelectionForm UpdateMyFontInterface Animation ItemPaintableFactory ABCustomItem BasicColor Exception Graphics NullAnimationFactory BasicColorFactory J2MEUtil RectangleFilledAdjustedAnimation RectangleAdjustedAnimation CommandTextItem Command

Type CommandCurrentSelectionForm Extends ScrollCurrentSelectionForm
    Field selectedAnimationArray:Animation[]
    Field unSelectedAnimationArray:Animation[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandCurrentSelectionForm()
        Self.selectedAnimationArray = New Animation[16]
        Self.unSelectedAnimationArray = New Animation[16]
    End Method
    

    Method jinit_CommandCurrentSelectionForm:CommandCurrentSelectionForm(title:String, items:ABCustomItem[], border:Int, moveForSmallScreen:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ScrollCurrentSelectionForm(title, items, ItemPaintableFactory_S.getInstance(), border, -3, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_CommandCurrentSelectionForm()
        Self.initAnimations()
        Self.addAll(items)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Self.updateAll(graphics_l, Self.getAllitems())
        Super.updateMeasurement(graphics_l)
    End Method
    

    Method initAnimations()
        Local nullAnimation:Animation = Animation(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
        If 1 Then
            Local index:Int = Self.selectedAnimationArray.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Self.selectedAnimationArray[index] = nullAnimation
            Wend
        End If
        If 1 Then
            Local index:Int = Self.unSelectedAnimationArray.Length
            #jl2
            While JR.preAddI(index, -1) >= 0
            Self.unSelectedAnimationArray[index] = nullAnimation
            Wend
        End If
    End Method
    

    Method addAll(items:ABCustomItem[])
        If 1 Then
            Local index:Int = items.Length
            #jl3
            While JR.preAddI(index, -1) >= 0
            Self.addAt(index, items[index])
            Wend
        End If
    End Method
    

    Method addAt(index:Int, item:ABCustomItem)
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local buttonColor:BasicColor = basicColorFactory_l.TRANSPARENT_GREY
        Local selectedButtonColor:BasicColor = basicColorFactory_l.TRANSPARENT_RED
        Local width:Int = item.getMinimumWidth()
        Local height:Int = item.getMinimumHeight()
        Local adjustedBorder:Int = 3
        Local offset:Int = -(Self.halfBorder + adjustedBorder)
        Local rectWidth:Int = (width + Self.border) - adjustedBorder
        Local rectHeight:Int = (height + Self.border) - adjustedBorder
        If J2MEUtil_S.isJ2ME() Or J2MEUtil_S.isHTML() Then
            Self.selectedAnimationArray[index] = New RectangleAdjustedAnimation.jinit_RectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor)
        Else
            Self.selectedAnimationArray[index] = New RectangleFilledAdjustedAnimation.jinit_RectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor)
        End If
        adjustedBorder = 4
        If J2MEUtil_S.isJ2ME() Or J2MEUtil_S.isHTML() Then
            Self.unSelectedAnimationArray[index] = New RectangleAdjustedAnimation.jinit_RectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor)
        Else
            Self.unSelectedAnimationArray[index] = New RectangleFilledAdjustedAnimation.jinit_RectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor)
        End If
    End Method
    

    Method updateAll(graphics_l:Graphics, items:ABCustomItem[])
        If 1 Then
            Local index:Int = items.Length
            #jl4
            While JR.preAddI(index, -1) >= 0
            items[index].preMeasurement(graphics_l)
            Self.updateAt(index, items[index])
            Wend
        End If
    End Method
    

    Method updateAt(index:Int, item:ABCustomItem)
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local buttonColor:BasicColor = basicColorFactory_l.TRANSPARENT_GREY
        Local selectedButtonColor:BasicColor = basicColorFactory_l.TRANSPARENT_RED
        Local width:Int = item.getMinimumWidth()
        Local height:Int = item.getMinimumHeight()
        Local adjustedBorder:Int = 3
        Local offset:Int = -(Self.halfBorder + adjustedBorder)
        Local rectWidth:Int = (width + Self.border) - adjustedBorder
        Local rectHeight:Int = (height + Self.border) - adjustedBorder
        If J2MEUtil_S.isJ2ME() Or J2MEUtil_S.isHTML() Then
            Local rectangleAdjustedAnimation_l:RectangleAdjustedAnimation = RectangleAdjustedAnimation(Self.selectedAnimationArray[index])
            rectangleAdjustedAnimation_l.setWidth(rectWidth)
            rectangleAdjustedAnimation_l.setHeight(rectHeight)
            rectangleAdjustedAnimation_l.setOffsetX(offset)
            rectangleAdjustedAnimation_l.setOffsetY(offset)
            rectangleAdjustedAnimation_l.setBasicColorP(selectedButtonColor)
        Else
            Local rectangleAdjustedAnimation_l:RectangleFilledAdjustedAnimation = RectangleFilledAdjustedAnimation(Self.selectedAnimationArray[index])
            rectangleAdjustedAnimation_l.setWidth(rectWidth)
            rectangleAdjustedAnimation_l.setHeight(rectHeight)
            rectangleAdjustedAnimation_l.setOffsetX(offset)
            rectangleAdjustedAnimation_l.setOffsetY(offset)
            rectangleAdjustedAnimation_l.setBasicColorP(selectedButtonColor)
        End If
        adjustedBorder = 4
        If J2MEUtil_S.isJ2ME() Or J2MEUtil_S.isHTML() Then
            Local rectangleAdjustedAnimation_l:RectangleAdjustedAnimation = RectangleAdjustedAnimation(Self.unSelectedAnimationArray[index])
            rectangleAdjustedAnimation_l.setWidth(rectWidth)
            rectangleAdjustedAnimation_l.setHeight(rectHeight)
            rectangleAdjustedAnimation_l.setOffsetX(offset)
            rectangleAdjustedAnimation_l.setOffsetY(offset)
            rectangleAdjustedAnimation_l.setBasicColorP(buttonColor)
        Else
            Local rectangleAdjustedAnimation_l:RectangleFilledAdjustedAnimation = RectangleFilledAdjustedAnimation(Self.unSelectedAnimationArray[index])
            rectangleAdjustedAnimation_l.setWidth(rectWidth)
            rectangleAdjustedAnimation_l.setHeight(rectHeight)
            rectangleAdjustedAnimation_l.setOffsetX(offset)
            rectangleAdjustedAnimation_l.setOffsetY(offset)
            rectangleAdjustedAnimation_l.setBasicColorP(buttonColor)
        End If
    End Method
    

    Method getSelectedCommand:Command()
        Local index:Int = Super.getSelectedIndex()
        Local commandTextItem_l:CommandTextItem = CommandTextItem(Self.get(index))
        Return commandTextItem_l.getCommand()
    End Method
    

    Method append:Int(item:ABCustomItem)
        Local result:Int = Super.append(item)
        Self.addAt(result, item)
        Return result
    End Method
    

    Method delete_(itemNum:Int)
        Super.delete_(itemNum)
    End Method
    

    Method deleteAll()
        Self.initAnimations()
        Super.deleteAll()
    End Method
    

    Method insert(itemNum:Int, item:ABCustomItem)
        Super.insert(itemNum, item)
    End Method
    

    Method set(itemNum:Int, item:ABCustomItem)
        Super.set(itemNum, item)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        Super.paint(graphics_l)
    End Method
    

    Method paintItem:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, x:Int, y:Int)
        Self.selectedAnimationArray[index].paintXY(graphics_l, x, y)
        Return Super.paintItem(graphics_l, index, item, x, y)
    End Method
    

    Method paintUnselectedItem:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, x:Int, y:Int)
        Self.unSelectedAnimationArray[index].paintXY(graphics_l, x, y)
        Return Super.paintUnselectedItem(graphics_l, index, item, x, y)
    End Method
End Type

Type CommandCurrentSelectionForm_S
    Global jinst:CommandCurrentSelectionForm_S

    Function jc:CommandCurrentSelectionForm_S()
        If jinst = Null Then
            jinst = New CommandCurrentSelectionForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

