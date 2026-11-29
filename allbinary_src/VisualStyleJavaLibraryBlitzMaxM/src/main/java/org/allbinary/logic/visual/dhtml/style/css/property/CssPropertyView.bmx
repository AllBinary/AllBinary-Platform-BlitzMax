' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property
' juses DomNodeInterface CommonStrings CssProperty Node Exception Document

Type CssPropertyView Extends JObject Implements DomNodeInterface
    Field commonStrings_t:CommonStrings
    Field cssProperty_CssPropertyView_t:CssProperty

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssPropertyView()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CssPropertyView:CssPropertyView(name:String)
        Self.jfields_CssPropertyView()
        Self.cssProperty_CssPropertyView_t = New CssProperty.jinit_CssProperty(name)
        Return Self
    End Method
    

    Method jinit_CssPropertyView:CssPropertyView(node_l:Node)
        Self.jfields_CssPropertyView()
        Self.cssProperty_CssPropertyView_t = New CssProperty.jinit_CssProperty(node_l)
        Return Self
    End Method
    

    Method jinit_CssPropertyView:CssPropertyView(cssProperty_l:CssProperty)
        Self.jfields_CssPropertyView()
        Self.cssProperty_CssPropertyView_t = cssProperty_l
        Return Self
    End Method
    

    Method getProperty:CssProperty()
        Return Self.cssProperty_CssPropertyView_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Return Self.cssProperty_CssPropertyView_t.toXmlNode(document_l)
    End Method
End Type

Type CssPropertyView_S
    Global jinst:CssPropertyView_S

    Function jc:CssPropertyView_S()
        If jinst = Null Then
            jinst = New CssPropertyView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

