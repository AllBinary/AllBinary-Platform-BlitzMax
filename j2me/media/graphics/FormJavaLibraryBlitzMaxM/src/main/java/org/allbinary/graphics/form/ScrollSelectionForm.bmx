' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses PaintableForm ItemPaintableFactory CommonStrings LogUtil Exception ABCustomItem BasicColor NullUtil StringUtil BasicColorFactory RectangleCollisionUtil ItemIndexPaintable ItemIndexDx ItemPaintable FormTypeFactory ScrollSelectionFormTempHorizontalPaintable ScrollSelectionFormTempHorizontalDx ScrollSelectionFormVerticalPaintable ScrollSelectionFormVericalDx ScrollSelectionFormHorizontalPaintable ScrollSelectionFormHorizontalDx Rectangle FormType Graphics GPoint CommonLabels StringMaker CommonSeps Canvas

Type ScrollSelectionForm Extends PaintableForm
    Field rectangleCollisionUtil_ScrollSelectionForm_t:RectangleCollisionUtil
    Field border:Int
    Field halfBorder:Int
    Field buttonBasicColor_ScrollSelectionForm:BasicColor
    Field scrollSelectionFormFormTypeItemIndexPaintable:ItemIndexPaintable
    Field formTypeItemIndexDx_ScrollSelectionForm:ItemIndexDx
    Field paintable:ItemPaintable
    Field adjustedExtraBorder_ScrollSelectionForm:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScrollSelectionForm()
        Self.rectangleCollisionUtil_ScrollSelectionForm_t = RectangleCollisionUtil_S.getInstance()
        Self.scrollSelectionFormFormTypeItemIndexPaintable = ItemIndexPaintable_S.getInstance()
        Self.formTypeItemIndexDx_ScrollSelectionForm = ItemIndexDx_S.getInstance()
        Self.paintable = ItemPaintableFactory_S.getInstance()
    End Method
    

    Method jinit_ScrollSelectionForm:ScrollSelectionForm(title:String, items:ABCustomItem[], formPaintableFactory:ItemPaintableFactory, border:Int, adjustedExtraBorder:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_PaintableForm(title, items, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_ScrollSelectionForm()
        Self.adjustedExtraBorder_ScrollSelectionForm = adjustedExtraBorder
        Self.buttonBasicColor_ScrollSelectionForm = foregroundBasicColor
        Self.border = border
        Self.halfBorder = (border Sar 1)
        Self.paintable = formPaintableFactory.getInstanceItemPaintable(Self)
        Return Self
    End Method
    

    Method init(rectangle_l:Rectangle, formType_l:FormType)
        Super.init(rectangle_l, formType_l)
        Local formTypeFactory_l:FormTypeFactory = FormTypeFactory_S.getInstance()
        If formType_l = formTypeFactory_l.HORIZONTAL_FORM Then
            Self.scrollSelectionFormFormTypeItemIndexPaintable = New ScrollSelectionFormHorizontalPaintable.jinit_ScrollSelectionFormHorizontalPaintable(Self)
            Self.formTypeItemIndexDx_ScrollSelectionForm = New ScrollSelectionFormHorizontalDx.jinit_ScrollSelectionFormHorizontalDx(Self)
        ElseIf formType_l = formTypeFactory_l.VERTICAL_CENTER_FORM Then
            Self.scrollSelectionFormFormTypeItemIndexPaintable = New ScrollSelectionFormVerticalPaintable.jinit_ScrollSelectionFormVerticalPaintable(Self)
            Self.formTypeItemIndexDx_ScrollSelectionForm = New ScrollSelectionFormVericalDx.jinit_ScrollSelectionFormVericalDx(Self)
        ElseIf formType_l = formTypeFactory_l.TEMP_HORIZONTAL_FORM Then
            Self.scrollSelectionFormFormTypeItemIndexPaintable = New ScrollSelectionFormTempHorizontalPaintable.jinit_ScrollSelectionFormTempHorizontalPaintable(Self)
            Self.formTypeItemIndexDx_ScrollSelectionForm = New ScrollSelectionFormTempHorizontalDx.jinit_ScrollSelectionFormTempHorizontalDx(Self)
        ElseIf formType_l = formTypeFactory_l.NULL_FORM_TYPE Then
        Else
            Throw New Exception.jinit_Exception(formTypeFactory_l.UNK)
        End If
    End Method
    

    Method paintItemHorizontal:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, x:Int, y:Int)
        Local width:Int = item.getMinimumWidth()
        Return ((x + width) + Self.border)
    End Method
    

    Method paintItemVertical:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, x:Int, y:Int)
        Local height:Int = item.getMinimumHeight()
        Return ((y + height) + Self.border)
    End Method
    

    Method paintItemTempHorizontal:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, x:Int, y:Int)
        Return 0
    End Method
    

    Method getSelectedIndexForPointHorizontalDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return (dx - Self.halfBorder)
    End Method
    

    Method getSelectedIndexForPointVerticalDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return (dx + Self.getDiffX(item))
    End Method
    

    Method getSelectedIndexForPointTempHorizontalDx:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return (dx + Self.getDiffX(item))
    End Method
    

    Method append:Int(item:ABCustomItem)
        Return Super.append(item)
    End Method
    

    Method getSelectedItem:ABCustomItem(point:GPoint)
        Local index:Int = Self.getSelectedIndexForPoint(point)
        If index <> -1 Then
            Return Self.get(index)
        Else
            Return ABCustomItem_S.getNullInstance()
        End If
        Return Null
    End Method
    

    Method getItemIndex:Int(item:ABCustomItem)
        Local nextItem:ABCustomItem
        Local size:Int = Self.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            nextItem = ABCustomItem(Self.get(index))
            If nextItem = item Then
                Return index
            End If
                index :+ 1
            Wend
        End If
        Return -1
    End Method
    

    Method getStartIndex:Int()
        Return 0
    End Method
    

    Method getSelectedIndexForPoint:Int(point:GPoint)
        Local start:Int = Self.getStartIndex()
        Local size:Int = Self.size()
        Local dx:Int = Self.getDx()
        Local dy:Int = Self.getDy()
        Local formTypeFactory_l:FormTypeFactory = FormTypeFactory_S.getInstance()
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(commonLabels_l.START_LABEL)
        stringBuffer.appendint(start)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(commonLabels_l.TOTAL_LABEL)
        stringBuffer.appendint(size)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, ScrollSelectionForm_S.jc().GET_SELECTED_INDEX)
        Local item:ABCustomItem
        Local width:Int = 0
        Local height:Int = 0
        Local diffX:Int = 0
        If 1 Then
            Local index:Int = start
            #jl2
            While index < size
            item = Self.get(index)
            width = item.getMinimumWidth()
            height = item.getMinimumHeight()
            diffX = Self.formTypeItemIndexDx_ScrollSelectionForm.getDx(index, item, dx, dy)
            Local jhaN86058:Int = point.getX(); If Self.rectangleCollisionUtil_ScrollSelectionForm_t.isInside(diffX, dy - Self.halfBorder, (diffX + width) + Self.border, ((dy + height) + Self.halfBorder) + 1, jhaN86058, point.getY()) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(commonLabels_l.ITEM_LABEL)
                stringBuffer.append(item.getLabel())
                stringBuffer.append(CommonSeps_S.getInstance().SPACE)
                stringBuffer.append(commonLabels_l.INDEX_LABEL)
                stringBuffer.appendint(index)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, ScrollSelectionForm_S.jc().GET_SELECTED_INDEX)
                Return index
            End If
            If Self.formType_t = formTypeFactory_l.HORIZONTAL_FORM Then
                dx = (dx + width) + Self.border
                If dx > Self.rectangle_t.getMaxX() Then
                    Exit jl2
                End If
            ElseIf Self.formType_t = formTypeFactory_l.VERTICAL_CENTER_FORM Then
                dy = (dy + height) + Self.border
                If dy > Self.rectangle_t.getMaxY() Then
                    Exit jl2
                End If
            ElseIf Self.formType_t = formTypeFactory_l.NULL_FORM_TYPE Then
            Else
                Throw New Exception.jinit_Exception(formTypeFactory_l.UNK)
            End If
                index :+ 1
            Wend
        End If
        Return -1
    End Method
    

    Method processInputKey:Int(gameKeyCode:Int)
        Local formTypeFactory_l:FormTypeFactory = FormTypeFactory_S.getInstance()
        If Self.size() = 0 Then
            Return -1
        End If
        Local index:Int = Self.getSelectedIndex()
        If (Self.formType_t = formTypeFactory_l.HORIZONTAL_FORM) Or (Self.formType_t = formTypeFactory_l.TEMP_HORIZONTAL_FORM) Then
            If gameKeyCode = Canvas_S.jc().RIGHT Then
                index :+ 1
            ElseIf gameKeyCode = Canvas_S.jc().LEFT Then
                index :- 1
            End If
        ElseIf Self.formType_t = formTypeFactory_l.VERTICAL_CENTER_FORM Then
            If gameKeyCode = Canvas_S.jc().DOWN Then
                index :+ 1
            ElseIf gameKeyCode = Canvas_S.jc().UP Then
                index :- 1
            End If
        ElseIf Self.formType_t = formTypeFactory_l.NULL_FORM_TYPE Then
        Else
            Throw New Exception.jinit_Exception(formTypeFactory_l.UNK)
        End If
        Local max:Int = Self.size() - 1
        If index < 0 Then
            Self.setSelectedIndex(0)
        ElseIf index > max Then
            Self.setSelectedIndex(max)
        Else
            Self.setSelectedIndex(index)
        End If
        Return -1
    End Method
    

    Method isInForm:Int(point:GPoint)
        Local jhaN87826:Int = Self.rectangle_t.getMaxX() + Self.border; Local jhaN87861:Int = Self.rectangle_t.getMaxY() + Self.border; Local jhaN87896:Int = point.getX(); If Self.rectangleCollisionUtil_ScrollSelectionForm_t.isInside(Self.x, Self.y - Self.halfBorder, jhaN87826, jhaN87861, jhaN87896, point.getY()) Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(StringUtil_S.getInstance().toString(point)).append(ScrollSelectionForm_S.jc().INSIDE_FORM).toString(), Self, ScrollSelectionForm_S.jc().IS_IN_FORM)
            Return True
        End If
        Return False
    End Method
    

    Method paintItem:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, x:Int, y:Int)
        item.paintXY(graphics_l, x, y)
        Local width:Int = item.getMinimumWidth()
        Local height:Int = item.getMinimumHeight()
        graphics_l.setColor(Self.getButtonBasicColor().intValue())
        Local adjustedBorder:Int = 3
        graphics_l.drawRect((x - Self.halfBorder) - adjustedBorder, (y - Self.halfBorder) - adjustedBorder, (width + Self.border) + Self.adjustedExtraBorder_ScrollSelectionForm, (height + Self.border) + Self.adjustedExtraBorder_ScrollSelectionForm)
        Return Self.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics_l, index, item, x, y)
    End Method
    

    Method paintUnselectedItem:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, x:Int, y:Int)
        graphics_l.setColor(Self.getButtonBasicColor().intValue())
        item.paintUnselected(graphics_l, x, y)
        Return Self.scrollSelectionFormFormTypeItemIndexPaintable.paint(graphics_l, index, item, x, y)
    End Method
    

    Method getDiffX:Int(item:ABCustomItem)
        Return 0
    End Method
    

    Method getDx:Int()
        Return Self.x
    End Method
    

    Method getDy:Int()
        Return Self.y
    End Method
    

    Method setButtonBasicColor(buttonBasicColor:BasicColor)
        Self.buttonBasicColor_ScrollSelectionForm = buttonBasicColor
    End Method
    

    Method getButtonBasicColor:BasicColor()
        Return Self.buttonBasicColor_ScrollSelectionForm
    End Method
End Type

Type ScrollSelectionForm_S
    Global jinst:ScrollSelectionForm_S
    Field NULL_SCROLL_SELECTION_FORM:Object
    Field NULL_SCROLL_SELECTION_HORIZONTAL_FORM:Object
    Field INSIDE_FORM:String
    Field IS_IN_FORM:String
    Field GET_SELECTED_INDEX:String

    Function jc:ScrollSelectionForm_S()
        If jinst = Null Then
            jinst = New ScrollSelectionForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_SCROLL_SELECTION_FORM = NullUtil_S.getInstance().NULL_OBJECT
        Self.NULL_SCROLL_SELECTION_HORIZONTAL_FORM = NullUtil_S.getInstance().NULL_OBJECT
        Self.INSIDE_FORM = " inside form"
        Self.IS_IN_FORM = "isInForm"
        Self.GET_SELECTED_INDEX = "getSelectedIndexForPoint"
    End Method
    

    Function createForm:PaintableForm(title:String, items:ABCustomItem[], formPaintableFactory:ItemPaintableFactory, border:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Try
            If formPaintableFactory = ItemPaintableFactory_S.getInstance() Then
                Return New ScrollSelectionForm.jinit_ScrollSelectionForm(title, items, formPaintableFactory, border, -3, backgroundBasicColor, foregroundBasicColor)
            Else
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Local logUtil_l:LogUtil = LogUtil_S.getInstance()
                logUtil_l.putF(commonStrings_l.EXCEPTION_t, logUtil_l, commonStrings_l.EXCEPTION_t)
                Return PaintableForm_S.getNullPaintableForm()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION_t, logUtil_l, commonStrings_l.EXCEPTION_t, e)
            Return PaintableForm_S.getNullPaintableForm()
        End Try
        Return Null
    End Function
    

    Function getNullScrollSelectionForm:ScrollSelectionForm()
        If ScrollSelectionForm_S.jc().NULL_SCROLL_SELECTION_FORM = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN81449:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN81496:ItemPaintableFactory = ItemPaintableFactory_S.getInstance(); Local jhaN81516:BasicColor = BasicColorFactory_S.getInstance().BLACK; ScrollSelectionForm_S.jc().NULL_SCROLL_SELECTION_FORM = ScrollSelectionForm_S.createForm(jhaN81449, New ABCustomItem[0], jhaN81496, 0, jhaN81516, BasicColorFactory_S.getInstance().WHITE)
        End If
        Return jcast_ScrollSelectionForm_scrollselectionform(ScrollSelectionForm_S.jc().NULL_SCROLL_SELECTION_FORM)
    End Function
    

    Function getNullScrollSelectionFormHorizontal:ScrollSelectionForm()
        If ScrollSelectionForm_S.jc().NULL_SCROLL_SELECTION_HORIZONTAL_FORM = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN81788:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN81835:ItemPaintableFactory = ItemPaintableFactory_S.getInstance(); Local jhaN81855:BasicColor = BasicColorFactory_S.getInstance().BLACK; ScrollSelectionForm_S.jc().NULL_SCROLL_SELECTION_HORIZONTAL_FORM = ScrollSelectionForm_S.createForm(jhaN81788, New ABCustomItem[0], jhaN81835, 0, jhaN81855, BasicColorFactory_S.getInstance().WHITE)
        End If
        Return jcast_ScrollSelectionForm_scrollselectionform(ScrollSelectionForm_S.jc().NULL_SCROLL_SELECTION_HORIZONTAL_FORM)
    End Function
End Type

Function jcast_ScrollSelectionForm_scrollselectionform:ScrollSelectionForm(o:Object)
    Return ScrollSelectionForm(o)
End Function

