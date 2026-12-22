' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ABCustomForm NullUtil StringUtil ABCustomItem BasicColorFactory CanvasStrings RectangleFactory Rectangle FormTypeFactory FormType BasicColor GPoint Exception

Type PaintableForm Extends ABCustomForm
    Field canvasStrings_t:CanvasStrings
    Field rectangle_t:Rectangle
    Field x:Int
    Field y:Int
    Field formType_t:FormType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaintableForm()
        Self.canvasStrings_t = CanvasStrings_S.getInstance()
        Self.rectangle_t = RectangleFactory_S.jc().SINGLETON
        Self.formType_t = FormTypeFactory_S.getInstance().NULL_FORM_TYPE
    End Method
    

    Method jinit_PaintableForm:PaintableForm(title:String, items:ABCustomItem[], backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ABCustomForm(title, items, backgroundBasicColor, foregroundBasicColor)
        Self.jfields_PaintableForm()
        Self.setSelectedIndex(0)
        Return Self
    End Method
    

    Method init(rectangle_l:Rectangle, formType_l:FormType)
        Self.rectangle_t = rectangle_l
        Local point:GPoint = Self.rectangle_t.getPoint()
        Self.x = point.getX()
        Self.y = point.getY()
        Self.formType_t = formType_l
    End Method
    

    Method getWidth:Int()
        Return Self.rectangle_t.getWidth()
    End Method
End Type

Type PaintableForm_S
    Global jinst:PaintableForm_S
    Field NULL_PAINTABLE_FORM:Object

    Function jc:PaintableForm_S()
        If jinst = Null Then
            jinst = New PaintableForm_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PAINTABLE_FORM = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullPaintableForm:PaintableForm()
        If PaintableForm_S.jc().NULL_PAINTABLE_FORM = NullUtil_S.getInstance().NULL_OBJECT Then
            Local jhaN72799:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN72846:BasicColor = BasicColorFactory_S.getInstance().BLACK; PaintableForm_S.jc().NULL_PAINTABLE_FORM = New PaintableForm.jinit_PaintableForm(jhaN72799, New ABCustomItem[0], jhaN72846, BasicColorFactory_S.getInstance().WHITE)
        End If
        Return PaintableForm(PaintableForm_S.jc().NULL_PAINTABLE_FORM)
    End Function
End Type

