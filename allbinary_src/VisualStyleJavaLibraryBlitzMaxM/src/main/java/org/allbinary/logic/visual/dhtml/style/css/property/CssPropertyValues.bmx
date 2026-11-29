' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property
' juses DomNodeInterface LogUtil BasicArrayList BasicArrayListD StdUtil HashMap DomSearchHelper CssPropertyValueData LogConfigTypes LogConfigTypeFactory Node DomData DomNodeHelper JInteger Exception CommonSeps StringMaker ModDomHelper CssPropertyData Document

Type CssPropertyValues Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field propertyValueVector_CssPropertyValues:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssPropertyValues()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CssPropertyValues:CssPropertyValues()
        Self.jfields_CssPropertyValues()
        Self.propertyValueVector_CssPropertyValues = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method jinit_CssPropertyValues:CssPropertyValues(node_l:Node)
        Self.jfields_CssPropertyValues()
        Local indexPropertyValueHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        Self.propertyValueVector_CssPropertyValues = New BasicArrayListD.jinit_BasicArrayListD()
        Local cssPropertyNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodes(CssPropertyValueData_S.getInstance().NAME, node_l.getChildNodes())
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().STYLE) Then
            Self.logUtil_t.putF("Number Of Properties: " + String(cssPropertyNodeVector.size()), Self, "CssProperties()")
        End If
        Local size:Int = cssPropertyNodeVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local cssPropertyValueNode:Node = Node(cssPropertyNodeVector.get(index))
            Local valueNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, cssPropertyValueNode.getChildNodes())
            Local propertyValue:String = DomNodeHelper_S.getTextNodeValue(valueNode)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().STYLE) Then
                Self.logUtil_t.putF("Property Value: " + propertyValue, Self, "CssProperties()")
            End If
            Local indexNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().INDEX, cssPropertyValueNode.getChildNodes())
            Local indexValue:String = DomNodeHelper_S.getTextNodeValue(indexNode)
            indexPropertyValueHashMap.put(indexValue, propertyValue)
                index :+ 1
            Wend
        End If
        Local size2:Int = indexPropertyValueHashMap.keySet().size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size2
            Local indexInt:JInteger = New JInteger.jinit_JInteger(index)
            Local propertyValue:String = String(indexPropertyValueHashMap.get(indexInt.toString()))
            Self.propertyValueVector_CssPropertyValues.add(propertyValue)
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local cssPropertyValueData_l:CssPropertyValueData = CssPropertyValueData_S.getInstance()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local size:Int = Self.propertyValueVector_CssPropertyValues.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local value:String = String(Self.propertyValueVector_CssPropertyValues.get(index))
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(cssPropertyValueData_l.NAME)
            stringBuffer.append(commonSeps_l.BRACKET_OPEN)
            stringBuffer.appendint(index)
            stringBuffer.append(commonSeps_l.BRACKET_CLOSE)
            hashMap_l.put(stringBuffer.toString(), value)
            index :+ 1
                index :+ 1
            Wend
        End If
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local hashMap_l:HashMap = Self.toHashMap()
            Self.logUtil_t.putF("CssPropertyValues HashMap: " + hashMap_l.toString(), Self, "toXmlNode()")
        End If
        Return ModDomHelper_S.createNameValueIndexNodes(document_l, CssPropertyData_S.getInstance().VALUES, CssPropertyValueData_S.getInstance().NAME, Self.propertyValueVector_CssPropertyValues)
    End Method
End Type

Type CssPropertyValues_S
    Global jinst:CssPropertyValues_S

    Function jc:CssPropertyValues_S()
        If jinst = Null Then
            jinst = New CssPropertyValues_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

