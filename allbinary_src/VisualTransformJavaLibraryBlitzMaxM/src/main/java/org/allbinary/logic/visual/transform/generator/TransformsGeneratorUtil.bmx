' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.generator
' juses LogUtil LogConfigTypes LogConfigTypeFactory TransformInfoObjectConfigInterface AbeClientInformationInterface TransformInfoInterface Exception BasicArrayList StringMaker TransformInfoDomNode TransformGeneratorUtil

Type TransformsGeneratorUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformsGeneratorUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformsGeneratorUtil:TransformsGeneratorUtil()
        Self.jfields_TransformsGeneratorUtil()
        Return Self
    End Method
    

    Method generateComponentsFromObjectConfig:String(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, group:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Started Group: " + group, Self, "generateComponentsFromObjectConfig(2)")
        End If
        Local transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface = transformInfoInterface_l.getObjectConfigInterface()
        Local result:String = Self.generateComponentsFromObjectConfig(abeClientInformation, transformInfoObjectConfigInterface_l, transformInfoInterface_l, group)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("End Group: " + group, Self, "generateComponentsFromObjectConfig(2)")
        End If
        Return result
    End Method
    

    Method generateComponentsFromObjectConfig:String(abeClientInformation:AbeClientInformationInterface, transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface, transformInfoInterface_l:TransformInfoInterface, group:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Started Group: " + group, Self, "generateComponentsFromObjectConfig()")
        End If
        Local transformInfoObjectConfigComponentVector:BasicArrayList = transformInfoObjectConfigInterface_l.getTransformsGroup(group)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Processing ")
            stringBuffer.appendint(transformInfoObjectConfigComponentVector.size())
            stringBuffer.append(" Components Group: ")
            stringBuffer.append(group)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "generateComponentsFromObjectConfig()")
        End If
        If transformInfoObjectConfigComponentVector.size() < 1 Then
            Throw New Exception.jinit_Exception("No Pages Generated For Template.")
        End If
        Local size:Int = transformInfoObjectConfigComponentVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local transformInfoObjectConfigComponent:TransformInfoDomNode = TransformInfoDomNode(transformInfoObjectConfigComponentVector.get(index))
            TransformGeneratorUtil_S.getInstance().generate(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface_l)
                index :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Done Group: " + group, Self, "generateComponentsFromObjectConfig()")
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("<!-- Generated all template views successfully for View: ")
        stringBuffer.append(transformInfoInterface_l.getName())
        stringBuffer.append("-->")
        Return stringBuffer.toString()
    End Method
End Type

Type TransformsGeneratorUtil_S
    Global jinst:TransformsGeneratorUtil_S
    Field instance:TransformsGeneratorUtil

    Function jc:TransformsGeneratorUtil_S()
        If jinst = Null Then
            jinst = New TransformsGeneratorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformsGeneratorUtil.jinit_TransformsGeneratorUtil()
    End Method
    

    Function getInstance:TransformsGeneratorUtil()
        Return TransformsGeneratorUtil_S.jc().instance
    End Function
End Type

