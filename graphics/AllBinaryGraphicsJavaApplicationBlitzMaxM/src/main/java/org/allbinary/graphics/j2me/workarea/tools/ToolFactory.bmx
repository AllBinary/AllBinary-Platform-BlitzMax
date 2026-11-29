' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses LogUtil CommonStrings GraphicsItemInterfaceFactoryInterface StatusFactory Exception GraphicItemFactory

Type ToolFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ToolFactory_t:CommonStrings
    Field selectedTool_ToolFactory:GraphicsItemInterfaceFactoryInterface
    Field tool_ToolFactory:String
    Field SELECTED_LABEL_ToolFactory:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ToolFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ToolFactory_t = CommonStrings_S.getInstance()
        Self.selectedTool_ToolFactory = Null
        Self.tool_ToolFactory = Null
        Self.SELECTED_LABEL_ToolFactory = "Selected: "
    End Method

    Method jinit_ToolFactory:ToolFactory()
        Self.jfields_ToolFactory()
        Return Self
    End Method
    

    Method setSelectedTool(tool:String)
        Try
            StatusFactory_S.getInstance().setStatus(Self.SELECTED_LABEL_ToolFactory + tool)
            Self.tool_ToolFactory = tool
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ToolFactory_t.EXCEPTION, Self, "setSelectionTool", e)
        End Try
    End Method
    

    Method getSelectedToolFactory:GraphicsItemInterfaceFactoryInterface()
        StatusFactory_S.getInstance().setStatus("Tool In Use: " + Self.tool_ToolFactory)
        If Self.tool_ToolFactory <> Null Then
            Self.selectedTool_ToolFactory = GraphicItemFactory_S.getInstance().getInstance(Self.tool_ToolFactory)
            Self.logUtil_t.putF("New Tool: " + JR.str(Self.selectedTool_ToolFactory), Self, "getSelectedToolFactory")
            Return Self.selectedTool_ToolFactory
        Else
            Return Null
        End If
        Return Null
    End Method
End Type

Type ToolFactory_S
    Global jinst:ToolFactory_S
    Field instance:ToolFactory

    Function jc:ToolFactory_S()
        If jinst = Null Then
            jinst = New ToolFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ToolFactory.jinit_ToolFactory()
    End Method
    

    Function getInstance:ToolFactory()
        Return ToolFactory_S.jc().instance
    End Function
End Type

