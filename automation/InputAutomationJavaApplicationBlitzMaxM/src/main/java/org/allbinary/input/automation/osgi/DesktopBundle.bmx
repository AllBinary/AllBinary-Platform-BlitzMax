' Generated Code Do Not Modify
' package org.allbinary.input.automation.osgi
' juses Bundle InputAutomationBundleActivator BundleContext BasicTextJDialog JDialog Exception

Type DesktopBundle Extends JObject
    Field bundle_DesktopBundle_t:Bundle
    

    Method jinit_DesktopBundle:DesktopBundle()
        Local bundleContext_l:BundleContext = InputAutomationBundleActivator_S.getBundleContext()
        If bundleContext_l <> Null Then
            Local bundleArray:Bundle[] = bundleContext_l.getBundles()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < bundleArray.Length
                Local bundle_l:Bundle = bundleArray[index]
                Local symbolicName:String = bundle_l.getSymbolicName()
                If (symbolicName).Compare(DesktopBundle_S.jc().DESKTOP_SYMBOLIC_NAME) = 0 Then
                    Self.bundle_DesktopBundle_t = bundle_l
                End If
                    index :+ 1
                Wend
            End If
        Else
            Local textJDialog:JDialog = New BasicTextJDialog.jinit_BasicTextJDialog("BundlContext is Null")
            textJDialog.setVisible(True)
        End If
        Return Self
    End Method
    

    Method start()
        Self.bundle_DesktopBundle_t.start()
    End Method
End Type

Type DesktopBundle_S
    Global jinst:DesktopBundle_S
    Field DESKTOP_SYMBOLIC_NAME:String

    Function jc:DesktopBundle_S()
        If jinst = Null Then
            jinst = New DesktopBundle_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DESKTOP_SYMBOLIC_NAME = "org.knopflerfish.bundle.desktop"
    End Method
End Type

