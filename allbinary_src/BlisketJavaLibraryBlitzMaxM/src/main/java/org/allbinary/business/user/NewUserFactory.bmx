' Generated Code Do Not Modify
' package org.allbinary.business.user
' juses User UserInterface Exception TransformInfoHttpInterface HttpServletRequest RequestParams HashMap UserRoleData CreateUserFactory TransformInfoInterface

Type NewUserFactory Extends JObject
    

    Method jinit_NewUserFactory:NewUserFactory()
        Return Self
    End Method
End Type

Type NewUserFactory_S
    Global jinst:NewUserFactory_S

    Function jc:NewUserFactory_S()
        If jinst = Null Then
            jinst = New NewUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:UserInterface()
        Return New User.jinit_User()
    End Function
    

    Function getInstance:UserInterface(transformInfoInterface_l:TransformInfoInterface)
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(transformInfoInterface_l)
        Local httpServletRequest_l:HttpServletRequest = HttpServletRequest(httpTransformInfoInterface.getPageContext().getRequest())
        Local hashMap_l:HashMap = New RequestParams.jinit_RequestParams(httpServletRequest_l).toHashMap()
        Local role:String = String(httpTransformInfoInterface.getPropertiesHashMap().get(UserRoleData_S.jc().NAME))
        hashMap_l.put(UserRoleData_S.jc().NAME, role)
        Return CreateUserFactory_S.getInstance(hashMap_l)
    End Function
    

    Function getInstance:UserInterface(httpServletRequest_l:HttpServletRequest, propertiesHashMap:HashMap)
        If propertiesHashMap <> Null Then
            Local requestHashMap:HashMap = New RequestParams.jinit_RequestParams(httpServletRequest_l).toHashMap()
            Local roleString:String = String(propertiesHashMap.get(UserRoleData_S.jc().NAME))
            requestHashMap.put(UserRoleData_S.jc().NAME, roleString)
            Return CreateUserFactory_S.getInstance(requestHashMap)
        Else
            Throw New Exception.jinit_Exception("Null HashMap")
        End If
        Return Null
    End Function
End Type

