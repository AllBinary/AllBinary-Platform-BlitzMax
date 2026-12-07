' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses DomNodeInterface LogUtil CategoryInterface CategoryData Node BasicArrayList LogConfigTypes LogConfigTypeFactory CategoryPropertiesInterface InterfaceUtil CommonSeps Exception CategoryPropertiesView Document

Type CategoryView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field categoryInterface_CategoryView_t:CategoryInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryView:CategoryView(categoryInterface_l:CategoryInterface)
        Self.jfields_CategoryView()
        Self.categoryInterface_CategoryView_t = categoryInterface_l
        Return Self
    End Method
    

    Method getCategoryInterface:CategoryInterface()
        Return Self.categoryInterface_CategoryView_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(CategoryData_S.getInstance().NAME)
        Local childCategoryVector:BasicArrayList = Self.categoryInterface_CategoryView_t.getChildNodes()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF("Number Of Children: " + String(childCategoryVector.size()), Self, "toXmlNode")
        End If
        Local size:Int = childCategoryVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local anyType:Object = childCategoryVector.get(i)
            Local categoryPropertiesInterface_l:CategoryPropertiesInterface = Null
            If InterfaceUtil_S.isImplemented("CategoryPropertiesInterface", anyType) Then
                categoryPropertiesInterface_l = CategoryPropertiesInterface(anyType)
            ElseIf InterfaceUtil_S.isImplemented("CategoryInterface", anyType) Then
                Local categoryInterface_l:CategoryInterface = jcast_CategoryView_categoryinterface(anyType)
                categoryPropertiesInterface_l = categoryInterface_l.getProperties()
            Else
                Local isImpl:String = InterfaceUtil_S.viewAll(JR.className(anyType), CommonSeps_S.getInstance().NEW_LINE)
                Throw New Exception.jinit_Exception(("CategoryView found unknown object.~n" + "Show Testing:") + isImpl)
            End If
            Local childCategoryNode:Node = New CategoryPropertiesView.jinit_CategoryPropertiesView(categoryPropertiesInterface_l).toXmlNode(document_l)
            node_l.appendChild(childCategoryNode)
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type CategoryView_S
    Global jinst:CategoryView_S

    Function jc:CategoryView_S()
        If jinst = Null Then
            jinst = New CategoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_CategoryView_categoryinterface:CategoryInterface(o:Object)
    Return CategoryInterface(o)
End Function

