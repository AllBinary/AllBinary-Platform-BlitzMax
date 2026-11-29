' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property
' juses DomNodeInterface LogUtil CssPropertyValues DomSearchHelper DomData Node DomNodeHelper LogConfigTypes LogConfigTypeFactory CssPropertyData Exception StdUtil HashMap ModDomHelper Document

Type CssProperty Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field propertyName_CssProperty:String
    Field cssPropertyValues_CssProperty_t:CssPropertyValues

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssProperty()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CssProperty:CssProperty(name:String)
        Self.jfields_CssProperty()
        Self.propertyName_CssProperty = name
        Self.cssPropertyValues_CssProperty_t = New CssPropertyValues.jinit_CssPropertyValues()
        Return Self
    End Method
    

    Method jinit_CssProperty:CssProperty(node_l:Node)
        Self.jfields_CssProperty()
        Local propertyNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, node_l.getChildNodes())
        Self.propertyName_CssProperty = DomNodeHelper_S.getTextNodeValue(propertyNode)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().STYLE) Then
            Self.logUtil_t.putF("Name: " + Self.getName(), Self, "CssProperty()")
        End If
        Local propertyValuesNode:Node = DomSearchHelper_S.getNode(CssPropertyData_S.getInstance().VALUES, node_l.getChildNodes())
        Self.cssPropertyValues_CssProperty_t = New CssPropertyValues.jinit_CssPropertyValues(propertyValuesNode)
        Return Self
    End Method
    

    Method getName:String()
        Return Self.propertyName_CssProperty
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(CssPropertyData_S.getInstance().NAME, Self.propertyName_CssProperty)
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMap()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("CssView HashMap: " + hashMap_l.toString(), Self, "toXmlNode()")
        End If
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, CssPropertyData_S.getInstance().NAME, Self.propertyName_CssProperty)
        node_l.appendChild(Self.cssPropertyValues_CssProperty_t.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type CssProperty_S
    Global jinst:CssProperty_S

    Function jc:CssProperty_S()
        If jinst = Null Then
            jinst = New CssProperty_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

