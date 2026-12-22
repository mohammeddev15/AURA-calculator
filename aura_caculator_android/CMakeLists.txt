cmake_minimum_required(VERSION 3.16)

project(aura_caculator_android VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.2 COMPONENTS Quick REQUIRED)


qt_add_executable(appaura_caculator_android
    main.cpp
)


qt_add_qml_module(appaura_caculator_android
    URI aura_caculator_android
    VERSION 1.0
    QML_FILES main.qml
    SOURCES backend.h backend.cpp
    QML_FILES about.qml
    QML_FILES calculate.qml
    QML_FILES first_start.qml
    QML_FILES list_players.qml
    QML_FILES StartUI.qml
    RESOURCES
    RESOURCES images/artistic-blurry-colorful-wallpaper-background.jpg
    RESOURCES android/AndroidManifest.xml android/build.gradle android/res/values/libs.xml
)

# Define target properties for Android with Qt 6 as:
    set_property(TARGET appaura_caculator_android APPEND PROPERTY QT_ANDROID_PACKAGE_SOURCE_DIR
                 ${CMAKE_CURRENT_SOURCE_DIR}/android)
# For more information, see https://doc.qt.io/qt-6/qt-add-executable.html#target-creation


# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appaura_caculator_android PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appaura_caculator_android
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appaura_caculator_android
    PRIVATE Qt6::Quick)

if(ANDROID)
    # 1. مسار مجلد include لم يتغير
    set(OPENSSL_INCLUDE_PATH "C:/Qt/android_openssl-master/include")

    # 2. المسار الأساسي لمجلدات المكتبات (ssl_3)
    set(OPENSSL_LIBS_BASE_PATH "C:/Qt/android_openssl-master/ssl_3")

    # 3. إضافة مسار الـ headers
    target_include_directories(appaura_caculator_android PRIVATE ${OPENSSL_INCLUDE_PATH})

    # 4. **الحل النهائي:** نربط مباشرة بالمسار الكامل للملفات الحقيقية
    # هذا يخبر CMake بتجاهل الملفات الصغيرة واستخدام الملفات الكبيرة مباشرة
    target_link_libraries(appaura_caculator_android PRIVATE
        "${OPENSSL_LIBS_BASE_PATH}/${CMAKE_ANDROID_ARCH_ABI}/libssl_3.so"
        "${OPENSSL_LIBS_BASE_PATH}/${CMAKE_ANDROID_ARCH_ABI}/libcrypto_3.so"
    )

    # رسالة للتأكيد
    message(STATUS "OpenSSL libraries explicitly linked for ABI: ${CMAKE_ANDROID_ARCH_ABI}")
endif()

include(GNUInstallDirs)
install(TARGETS appaura_caculator_android
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})



if(ANDROID)
    # تأكد من أن هذا المسار هو نفس المسار الذي استخدمته لربط المكتبات
    set(OPENSSL_LIBS_DEST_PATH "C:/Qt/android_openssl-master/ssl_3")

    # قائمة الملفات التي يجب نسخها (ملفات .so)
    set(OPENSSL_DEPLOY_LIBS
        "${OPENSSL_LIBS_DEST_PATH}/${CMAKE_ANDROID_ARCH_ABI}/libssl_3.so"
        "${OPENSSL_LIBS_DEST_PATH}/${CMAKE_ANDROID_ARCH_ABI}/libcrypto_3.so"
    )

    # نسخ المكتبات إلى مجلد lib الخاص بالتطبيق على الأندرويد
    # Qt Creator سيقوم بجمع هذه الملفات ووضعها في المكان الصحيح على الجهاز
    foreach(lib ${OPENSSL_DEPLOY_LIBS})
        get_filename_component(lib_name ${lib} NAME)
        add_custom_command(TARGET appaura_caculator_android POST_BUILD
            COMMAND ${CMAKE_COMMAND} -E copy_if_different ${lib}
            "${CMAKE_CURRENT_BINARY_DIR}/android-build/libs/${CMAKE_ANDROID_ARCH_ABI}/${lib_name}"
            COMMENT "Copying OpenSSL library ${lib_name} for deployment"
        )
    endforeach()
endif()
# --- END: Added for OpenSSL deployment ---
