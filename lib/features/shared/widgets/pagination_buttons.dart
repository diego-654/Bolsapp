import 'package:flutter/material.dart';
import 'package:sab_bolsapp/constants/app_colors.dart';

enum PaginationMode {
  buttons,
  dots,
}

class PaginationCustom extends StatelessWidget {
  final int currentPage;
  final int totalItems;
  final Function(int) onPageChanged;

  final PaginationMode mode;

  final PaginationControl? paginationControl;

  final PagesButtonsStyle pagesButtonsStyle;

  final DotsStyle dotsStyle;

  const PaginationCustom({
    super.key,
    required this.currentPage,
    required this.totalItems,
    required this.onPageChanged,
    this.mode = PaginationMode.buttons,
    this.paginationControl,
    PagesButtonsStyle?
        pagesButtonsStyle, // Cambiado a nullable para proporcionar un valor predeterminado
    DotsStyle?
        dotsStyle, // Cambiado a nullable para proporcionar un valor predeterminado
  })  : pagesButtonsStyle = pagesButtonsStyle ??
            const PagesButtonsStyle(), // Valor predeterminado no nulo
        dotsStyle = dotsStyle ?? const DotsStyle();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWebScreen = constraints.maxWidth > 600;
        return SizedBox(
          width: isWebScreen
              ? MediaQuery.of(context).size.width * 0.6
              : MediaQuery.of(context).size.width,
          child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (paginationControl != null) ...[
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        if (currentPage > 1) {
                          onPageChanged(currentPage - 1);
                        }
                      },
                      child: AbsorbPointer(
                        child: (paginationControl!.iconPreviousBuilder == null)
                            ? IconButton(
                                icon: paginationControl!.iconPrevious,
                                // color: currentPage > 1
                                //     ? paginationControl!.color
                                //     : paginationControl!.disableColor,
                                color: Colors.white,
                                iconSize: paginationControl?.size ?? 10,
                                padding: paginationControl?.padding,
                                style: const ButtonStyle(
                                  shape:
                                      MaterialStatePropertyAll(CircleBorder()),
                                ),
                                onPressed: currentPage > 1 ? () {} : null,
                              )
                            : paginationControl!.iconPreviousBuilder!(),
                      ),
                    ),
                  )
                ],
                // Corrección del uso de la condición dentro de la lista
                ...(mode == PaginationMode.dots
                    ? calculateDots()
                    : calculateButtons(pagesButtonsStyle.buttonBuilder)),

                if (paginationControl != null) ...[
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        if (currentPage < totalItems) {
                          onPageChanged(currentPage + 1);
                        }
                      },
                      child: AbsorbPointer(
                        child: (paginationControl!.iconNextBuilder == null)
                            ? IconButton(
                                icon: paginationControl!.iconNext,
                                // color: currentPage < totalItems
                                //     ? paginationControl!.color
                                //     : paginationControl!.disableColor,
                                color: AppColors.white,
                                iconSize: paginationControl?.size ?? 10,
                                padding: paginationControl?.padding,
                                style: const ButtonStyle(
                                  shape:
                                      MaterialStatePropertyAll(CircleBorder()),
                                ),
                                onPressed:
                                    currentPage < totalItems ? () {} : null,
                              )
                            : paginationControl!.iconNextBuilder!(),
                      ),
                    ),
                  ),
                ],
              ]
              // .map((widget) => Expanded(child: widget))
              // .toList(), // Expande cada widget para ocupar todo el espacio disponible
              ),
        );
      },
    );
  }

  List<Widget> calculateDots() {
    List<Widget> dots = [];
    for (int i = 1; i <= totalItems; i++) {
      dots.add(
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.0),
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
            ),
          ),
        ),
      );
    }
    return dots;
  }

  List<Widget> calculateButtons(Widget Function(int page)? buttonBuilder) {
    List<Widget> buttons = [];

    // Define el número máximo de páginas de botones a mostrar
    int maxButtonPages = 4; // Puedes ajustar este valor según lo necesites

    // Calcula los números de página que se mostrarán en los botones
    List<int> buttonPages =
        calculateButtonPages(currentPage, totalItems, maxButtonPages);

    // Agrega botones para la primera página si no está en la lista de páginas de botones
    if (!buttonPages.contains(1)) {
      buttons.add(paginationButton(1, buttonBuilder));
      // Agrega puntos suspensivos si la segunda página no está en la lista de páginas de botones
      if (!buttonPages.contains(2)) {
        buttons.add(
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '...',
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight:
                      FontWeight.bold, // Haz que el texto esté en negrita
                ),
              ),
            ],
          ),
        );
      }
    }

    // Agrega botones para cada página en la lista de páginas de botones
    for (var page in buttonPages) {
      buttons.add(paginationButton(page, buttonBuilder));
    }

    // Agrega puntos suspensivos si la última página no está en la lista de páginas de botones
    if (!buttonPages.contains(totalItems)) {
      if (!buttonPages.contains(totalItems - 1)) {
        buttons.add(
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '...',
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight:
                      FontWeight.bold, // Haz que el texto esté en negrita
                ),
              ),
            ],
          ),
        );
      }
      // Agrega un botón para la última página
      buttons.add(paginationButton(totalItems, buttonBuilder));
    }

    return buttons;
  }

// Método para calcular las páginas de los botones
  List<int> calculateButtonPages(
      int currentPage, int totalItems, int maxButtonPages) {
    // Verifica si totalItems es menor que maxButtonPages
    if (totalItems <= maxButtonPages) {
      return List.generate(totalItems, (index) => index + 1);
    }

    // Calcula el rango de páginas de botones
    int start = (currentPage - (maxButtonPages ~/ 2))
        .clamp(1, totalItems - maxButtonPages + 1);
    int end = (start + maxButtonPages - 1).clamp(1, totalItems);

    // Genera la lista de páginas de botones en el rango calculado
    return List.generate(end - start + 1, (index) => start + index);
  }

  Widget paginationButton(int page, Widget Function(int page)? buttonBuilder) {
    return (buttonBuilder == null)
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ElevatedButton(
              onPressed: () => onPageChanged(page),
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                padding: EdgeInsets
                    .zero, // Elimina el espacio interno predeterminado
                fixedSize: const Size(24, 24),
                minimumSize: const Size(24, 24), // Establece un tamaño mínimo
                backgroundColor: (page == currentPage)
                    ? pagesButtonsStyle.activeButtonColor
                    : Colors.transparent,
                shadowColor: Colors.transparent, // Elimina el color de sombra
                elevation: 0, // Elimina la sombra del botón
              ),
              child: Text(
                '$page',
                style: TextStyle(
                  fontWeight:
                      (page == currentPage) ? FontWeight.w700 : FontWeight.w400,
                  color: AppColors.white,
                  fontSize: pagesButtonsStyle
                      .fontSize, // Ajusta el tamaño del texto según sea necesario
                ),
              ),
            ),
          )
        : buttonBuilder(page);
  }
}

class PaginationControl {
  final Widget iconNext;
  final Widget iconPrevious;

  final Color? color;
  final Color? disableColor;
  final double size;
  final EdgeInsets padding;
  final Widget Function()? iconPreviousBuilder;
  final Widget Function()? iconNextBuilder;

  PaginationControl({
    this.iconNext = const Icon(Icons.arrow_forward_ios),
    this.iconPrevious = const Icon(Icons.arrow_back_ios),
    this.color,
    this.disableColor,
    this.size = 15.0,
    this.padding = const EdgeInsets.all(5.0),
    this.iconPreviousBuilder,
    this.iconNextBuilder,
  });
}

class PagesButtonsStyle {
  final Color activeButtonColor;
  final Color inactiveButtonColor;

  final Color activePageColor;
  final Color inactivePageColor;

  final double fontSize;
  final ButtonStyle? buttonStyle;

  final Widget Function(int page)? buttonBuilder;

  const PagesButtonsStyle(
      {this.activeButtonColor = Colors.blue,
      this.inactiveButtonColor = const Color.fromARGB(255, 255, 255, 255),
      this.activePageColor = Colors.white,
      this.inactivePageColor = Colors.black,
      this.fontSize = 12.0,
      this.buttonStyle,
      this.buttonBuilder});
}

class DotsStyle {
  final Color activeColor;
  final Color inactiveColor;
  final double dotSize;
  final EdgeInsets margin;

  const DotsStyle({
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.grey,
    this.dotSize = 8.0,
    this.margin = const EdgeInsets.symmetric(horizontal: 2.0),
  });
}
