' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ScrollSelectionForm UpdateMyFontInterface ItemPaintableFactory ABCustomItem Rectangle FormType BasicColor Exception NullPaintable Paintable ItemIndexPaintable BasicColorFactory UpdateMyFontProcessor MyFontProcessor J2MEUtil MultipleScrollSelectionFormRectPaintable Graphics FormTypeFactory MultipleScrollSelectionFormVerticalPaintable MultipleScrollSelectionFormHorizontalPaintable Font PreLogUtil StringMaker

Type MultipleScrollSelectionHorizontalForm Extends ScrollSelectionForm Implements UpdateMyFontInterface
    Field rectPaintable_MultipleScrollSelectionHorizontalForm:Paintable
    Field multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_MultipleScrollSelectionHorizontalForm:ItemIndexPaintable
    Field backgroundColor_MultipleScrollSelectionHorizontalForm:Int
    Field myFontProcessor_MultipleScrollSelectionHorizontalForm_t:MyFontProcessor
    Field logged_MultipleScrollSelectionHorizontalForm:Int
    Field fontHeight_MultipleScrollSelectionHorizontalForm:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MultipleScrollSelectionHorizontalForm()
        Self.rectPaintable_MultipleScrollSelectionHorizontalForm = NullPaintable_S.getInstance()
        Self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_MultipleScrollSelectionHorizontalForm = ItemIndexPaintable_S.getInstance()
        Self.backgroundColor_MultipleScrollSelectionHorizontalForm = BasicColorFactory_S.getInstance().TRANSPARENT_GREY.intValue()
        Self.myFontProcessor_MultipleScrollSelectionHorizontalForm_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.logged_MultipleScrollSelectionHorizontalForm = False
        Self.fontHeight_MultipleScrollSelectionHorizontalForm = 0
    End Method
    

    Method jinit_MultipleScrollSelectionHorizontalForm:MultipleScrollSelectionHorizontalForm(title:String, items:ABCustomItem[], formPaintableFactory:ItemPaintableFactory, border:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ScrollSelectionForm(title, items, formPaintableFactory, border, 3, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_MultipleScrollSelectionHorizontalForm()
        If J2MEUtil_S.isJ2ME() Or J2MEUtil_S.isHTML() Then
        Else
            Self.rectPaintable_MultipleScrollSelectionHorizontalForm = New MultipleScrollSelectionFormRectPaintable.jinit_MultipleScrollSelectionFormRectPaintable(Self)
        End If
        Return Self
    End Method
    

    Method fillRect(graphics_l:Graphics)
        graphics_l.setColor(Self.backgroundColor_MultipleScrollSelectionHorizontalForm)
        Local jhaN76044:Int = Self.rectangle_t.getWidth(); graphics_l.fillRect(Self.x, Self.y, jhaN76044, Self.rectangle_t.getHeight())
    End Method
    

    Method init(rectangle_l:Rectangle, formType_l:FormType)
        Super.init(rectangle_l, formType_l)
        Local formTypeFactory_l:FormTypeFactory = FormTypeFactory_S.getInstance()
        If formType_l = formTypeFactory_l.HORIZONTAL_FORM Then
            Self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_MultipleScrollSelectionHorizontalForm = New MultipleScrollSelectionFormHorizontalPaintable.jinit_MultipleScrollSelectionFormHorizontalPaintable(Self)
        ElseIf formType_l = formTypeFactory_l.VERTICAL_CENTER_FORM Then
            Self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_MultipleScrollSelectionHorizontalForm = New MultipleScrollSelectionFormVerticalPaintable.jinit_MultipleScrollSelectionFormVerticalPaintable(Self)
        ElseIf formType_l = formTypeFactory_l.NULL_FORM_TYPE Then
        Else
            Throw New Exception.jinit_Exception(formTypeFactory_l.UNK)
        End If
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_MultipleScrollSelectionHorizontalForm = font_l.getHeight()
        Self.myFontProcessor_MultipleScrollSelectionHorizontalForm_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paintHorizontal:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Local dx2:Int = Self.paintItem(graphics_l, index, item, dx, dy) + Self.border
        Self.paintable.paint(graphics_l, index, dx, dy)
        dx = dx2
        Return dx
    End Method
    

    Method paintVertical:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Self.paintItem(graphics_l, index, item, dx, dy)
        Self.paintable.paint(graphics_l, index, dx, dy)
        Return dx
    End Method
    

    Method getStartIndex:Int()
        Return Self.getSelectedIndex()
    End Method
    

    Method paint(graphics_l:Graphics)
        Try
            Self.myFontProcessor_MultipleScrollSelectionHorizontalForm_t.process(graphics_l)
            Local start:Int = Self.getStartIndex()
            Local size:Int = Self.size()
            Local dx:Int = Self.x
            Local dy:Int = Self.y
            Self.rectPaintable_MultipleScrollSelectionHorizontalForm.paint(graphics_l)
            graphics_l.drawString(Self.getTitle(), Self.x, Self.y - Self.fontHeight_MultipleScrollSelectionHorizontalForm, 0)
            Local item:ABCustomItem
            If 1 Then
                Local index:Int = start
                #jl1
                While index < size
                item = Self.get(index)
                If dx >= Self.rectangle_t.getMaxX() Then
                    If Self.logged_MultipleScrollSelectionHorizontalForm Then
                    Else
                        Self.logged_MultipleScrollSelectionHorizontalForm = True
                        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("painting beyond maxx: ").appendint(Self.rectangle_t.getMaxX()).toString(), Self, Self.canvasStrings_t.PAINT)
                    End If
                End If
                dx = Self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable_MultipleScrollSelectionHorizontalForm.paint(graphics_l, index, item, dx, dy)
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            PreLogUtil_S.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.canvasStrings_t.PAINT)
        End Try
    End Method
End Type

Type MultipleScrollSelectionHorizontalForm_S
    Global jinst:MultipleScrollSelectionHorizontalForm_S

    Function jc:MultipleScrollSelectionHorizontalForm_S()
        If jinst = Null Then
            jinst = New MultipleScrollSelectionHorizontalForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createForm_a7:ScrollSelectionForm(title:String, items:ABCustomItem[], rectangle_l:Rectangle, formType_l:FormType, border:Int, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Local scrollSelectionForm_l:ScrollSelectionForm = New MultipleScrollSelectionHorizontalForm.jinit_MultipleScrollSelectionHorizontalForm(title, items, ItemPaintableFactory_S.getInstance(), border, backgroundBasicColor, foregroundBasicColor)
        scrollSelectionForm_l.init(rectangle_l, formType_l)
        Return scrollSelectionForm_l
    End Function
End Type

