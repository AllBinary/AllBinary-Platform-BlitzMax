' Generated Code Do Not Modify
' package org.allbinary.logic.visual.theme
' juses DomNodeInterface ThemeInterface Exception ModDomHelper ThemeData Node Document

Type ThemePropertiesView Extends JObject Implements DomNodeInterface
    Field themeInterface_ThemePropertiesView_t:ThemeInterface
    

    Method jinit_ThemePropertiesView:ThemePropertiesView(themeInterface_l:ThemeInterface)
        Self.themeInterface_ThemePropertiesView_t = themeInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, ThemeData_S.getInstance().NAME, Self.themeInterface_ThemePropertiesView_t.toHashMap())
        Return node_l
    End Method
End Type

Type ThemePropertiesView_S
    Global jinst:ThemePropertiesView_S

    Function jc:ThemePropertiesView_S()
        If jinst = Null Then
            jinst = New ThemePropertiesView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

