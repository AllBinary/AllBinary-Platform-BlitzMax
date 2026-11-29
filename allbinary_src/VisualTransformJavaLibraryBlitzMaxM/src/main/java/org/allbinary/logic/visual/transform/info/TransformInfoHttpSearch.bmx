' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses TransformInfoHttp StringUtil SearchRequest Exception StringMaker URLGLOBALS FREEBLISKET_PATH_GLOBALS AbPathData AbPath

Type TransformInfoHttpSearch Extends TransformInfoHttp
    

    Method jinit_TransformInfoHttpSearch:TransformInfoHttpSearch(searchRequest_l:SearchRequest)
        Self.jinit_TransformInfoHttp(searchRequest_l.getPropertiesHashMap(), searchRequest_l.getPageContext())
        If searchRequest_l.getStoreFront().getName() <> Null Then
            Self.setStoreName(searchRequest_l.getStoreFront().getName())
        Else
            Self.setStoreName(StringUtil_S.getInstance().EMPTY_STRING)
        End If
        Local dataFileName:String = searchRequest_l.getXslFile()
        Self.setTemplateFile(dataFileName)
        Return Self
    End Method
    

    Method getPath:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(URLGLOBALS_S.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH)
        stringBuffer.append(Self.getStoreName())
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Return stringBuffer.toString()
    End Method
    

    Method getTemplateFilePath:AbPath()
        Return New AbPath.jinit_AbPath(Self.getPath(), Self.getTemplateFile())
    End Method
    

    Method getObjectConfigFilePath:AbPath()
        Return New AbPath.jinit_AbPath(Self.getPath(), Self.getObjectConfigFile())
    End Method
    

    Method getDataFilePath:AbPath()
        Return New AbPath.jinit_AbPath(Self.getPath(), Self.getDataFile())
    End Method
End Type

Type TransformInfoHttpSearch_S
    Global jinst:TransformInfoHttpSearch_S

    Function jc:TransformInfoHttpSearch_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpSearch_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

