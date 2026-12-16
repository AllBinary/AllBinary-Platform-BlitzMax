' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ScrollSelectionForm UpdateMyFontInterface UpdateMyFontProcessor MyFontProcessor Processor ItemIndexDx ABCustomItem ItemPaintableFactory BasicColor Exception FormTypeFactory VerticalFormProcessor VerticalItemIndexDx HorizontalFormProcessor HorizontalItemIndexDx TempHorizontalFormProcessor TempHorizontalItemIndexDx Rectangle FormType Graphics

Type ScrollCurrentSelectionForm Extends ScrollSelectionForm Implements UpdateMyFontInterface
    Field moveForSmallScreen_ScrollCurrentSelectionForm:Int
    Field updateMyFontProcessor:MyFontProcessor
    Field myFontProcessor_t:MyFontProcessor
    Field processor_t:Processor
    Field preItemIndexDx_ScrollCurrentSelectionForm:ItemIndexDx
    Field dx_ScrollCurrentSelectionForm:Int
    Field dy_ScrollCurrentSelectionForm:Int
    Field maxWidth_ScrollCurrentSelectionForm:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScrollCurrentSelectionForm()
        Self.updateMyFontProcessor = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
        Self.processor_t = Processor_S.getInstance()
        Self.preItemIndexDx_ScrollCurrentSelectionForm = ItemIndexDx_S.getInstance()
        Self.maxWidth_ScrollCurrentSelectionForm = 0
    End Method
    

    Method jinit_ScrollCurrentSelectionForm:ScrollCurrentSelectionForm(title:String, items:ABCustomItem[], formPaintableFactory:ItemPaintableFactory, border:Int, adjustedExtraBorder:Int, moveForSmallScreen:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ScrollSelectionForm(title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_ScrollCurrentSelectionForm()
        Self.moveForSmallScreen_ScrollCurrentSelectionForm = moveForSmallScreen
        Return Self
    End Method
    

    Method init(rectangle_l:Rectangle, formType_l:FormType)
        Super.init(rectangle_l, formType_l)
        Local formTypeFactory_l:FormTypeFactory = FormTypeFactory_S.getInstance()
        If formType_l = formTypeFactory_l.TEMP_HORIZONTAL_FORM Then
            Self.processor_t = New TempHorizontalFormProcessor.jinit_TempHorizontalFormProcessor(Self)
            Self.preItemIndexDx_ScrollCurrentSelectionForm = New TempHorizontalItemIndexDx.jinit_TempHorizontalItemIndexDx(Self)
        ElseIf formType_l = formTypeFactory_l.HORIZONTAL_FORM Then
            Self.processor_t = New HorizontalFormProcessor.jinit_HorizontalFormProcessor(Self)
            Self.preItemIndexDx_ScrollCurrentSelectionForm = New HorizontalItemIndexDx.jinit_HorizontalItemIndexDx(Self)
        ElseIf formType_l = formTypeFactory_l.VERTICAL_CENTER_FORM Then
            Self.processor_t = New VerticalFormProcessor.jinit_VerticalFormProcessor(Self)
            Self.preItemIndexDx_ScrollCurrentSelectionForm = New VerticalItemIndexDx.jinit_VerticalItemIndexDx(Self)
        ElseIf formType_l = formTypeFactory_l.NULL_FORM_TYPE Then
        Else
            Self.logUtil_t.putF(formTypeFactory_l.UNK, Self, Self.commonStrings_t.INIT)
        End If
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Self.myFontProcessor_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method processTempHorizontalForm()
        Self.dx_ScrollCurrentSelectionForm = (Self.x - 30) + (Self.rectangle_t.getWidth() Sar 1)
        Self.dy_ScrollCurrentSelectionForm = Self.y
    End Method
    

    Method processHorizontalForm()
        Local size:Int = Self.size()
        Local totalWidth:Int = 0
        Local item:ABCustomItem
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            item = Self.get(index)
            totalWidth :+ item.getMinimumWidth() + Self.border
                index :+ 1
            Wend
        End If
        Self.dx_ScrollCurrentSelectionForm = (Self.x + (Self.rectangle_t.getWidth() Sar 1)) - (totalWidth Sar 1)
        Self.dy_ScrollCurrentSelectionForm = Self.y + (Self.rectangle_t.getHeight() Sar 1)
        If Self.moveForSmallScreen_ScrollCurrentSelectionForm Then
            Local maxTitleHeight:Int = 175
            If Self.dy_ScrollCurrentSelectionForm < maxTitleHeight Then
                Self.dy_ScrollCurrentSelectionForm = maxTitleHeight
            End If
        End If
    End Method
    

    Method processVerticalForm()
        Local totalHeight:Int = 0
        Local size:Int = Self.size()
        Local item2:ABCustomItem
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            item2 = Self.get(index)
            If Self.maxWidth_ScrollCurrentSelectionForm < item2.getMinimumWidth() Then
                Self.maxWidth_ScrollCurrentSelectionForm = item2.getMinimumWidth()
            End If
            totalHeight :+ item2.getMinimumHeight() + Self.border
                index :+ 1
            Wend
        End If
        Self.dx_ScrollCurrentSelectionForm = ((Self.rectangle_t.getWidth() - Self.maxWidth_ScrollCurrentSelectionForm) / 2)
        If Self.size() > 0 Then
            Self.dy_ScrollCurrentSelectionForm = Self.y + ((Self.rectangle_t.getHeight() - totalHeight) / 2)
            If Self.moveForSmallScreen_ScrollCurrentSelectionForm Then
                Local maxTitleHeight:Int = 175
                If Self.dy_ScrollCurrentSelectionForm < maxTitleHeight Then
                    Self.dy_ScrollCurrentSelectionForm = maxTitleHeight
                End If
            End If
        Else
            Self.dy_ScrollCurrentSelectionForm = Self.y
        End If
    End Method
    

    Method getXTempHorizontalForm:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return Self.getDiffX(item)
    End Method
    

    Method getXHorizontalForm:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return 0
    End Method
    

    Method getXVerticalForm:Int(index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return (Self.getDiffX(item) + Self.halfBorder)
    End Method
    

    Method getDiffX:Int(item:ABCustomItem)
        Return ((Self.maxWidth_ScrollCurrentSelectionForm - item.getMinimumWidth()) Sar 1)
    End Method
    

    Method getDx:Int()
        Return Self.dx_ScrollCurrentSelectionForm
    End Method
    

    Method getDy:Int()
        Return Self.dy_ScrollCurrentSelectionForm
    End Method
    

    Method paint(graphics_l:Graphics)
        Try
            Self.processor_t.process()
            Local delta:Int = 0
            Local deltaX:Int = Self.getDx()
            Local deltaY:Int = Self.getDy()
            Local size:Int = Self.size()
            Local formTypeFactory_l:FormTypeFactory = FormTypeFactory_S.getInstance()
            Local item:ABCustomItem
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                item = Self.get(index)
                Local diffX:Int = Self.preItemIndexDx_ScrollCurrentSelectionForm.getDx(index, item, Self.dx_ScrollCurrentSelectionForm, Self.dy_ScrollCurrentSelectionForm)
                If index = Self.getSelectedIndex() Then
                    delta = Self.paintItem(graphics_l, index, item, deltaX + diffX, deltaY)
                    Self.paintable.paint(graphics_l, index, deltaX + diffX, deltaY)
                Else
                    delta = Self.paintUnselectedItem(graphics_l, index, item, deltaX + diffX, deltaY)
                    Self.paintable.paint(graphics_l, index, deltaX + diffX, deltaY)
                End If
                If Self.formType_t = formTypeFactory_l.TEMP_HORIZONTAL_FORM Then
                ElseIf Self.formType_t = formTypeFactory_l.HORIZONTAL_FORM Then
                    deltaX = delta
                ElseIf Self.formType_t = formTypeFactory_l.VERTICAL_CENTER_FORM Then
                    deltaY = delta
                Else
                    Throw New Exception.jinit_Exception(formTypeFactory_l.UNK)
                End If
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.canvasStrings_t.PAINT, e)
        End Try
    End Method
End Type

Type ScrollCurrentSelectionForm_S
    Global jinst:ScrollCurrentSelectionForm_S

    Function jc:ScrollCurrentSelectionForm_S()
        If jinst = Null Then
            jinst = New ScrollCurrentSelectionForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

