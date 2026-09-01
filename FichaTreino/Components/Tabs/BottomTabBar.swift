//
//  BottomTabBar.swift
//  FichaTreino
//
//  Created by Jonathas Moraes on 30/08/26.
//

import SwiftUI

struct BottomTabBar: View {

    @Binding var selectedTab: Int

    private let tabs = [
        ("house.fill", "Início"),
        ("dumbbell.fill", "Treinos"),
        ("clock", "Histórico"),
        ("person", "Perfil")
    ]

    var body: some View {

        HStack {

            ForEach(
                tabs.indices,
                id: \.self
            ) { index in

                Button(action: {
                    selectedTab = index
                }) {

                    VStack(spacing: 5) {

                        Image(
                            systemName: tabs[index].0
                        )
                        .font(
                            .system(
                                size: 19,
                                weight: .medium
                            )
                        )

                        Text(tabs[index].1)
                            .font(
                                .system(size: 11)
                            )
                    }
                    .foregroundColor(
                        selectedTab == index
                            ? ColorTheme.primary.color
                            : .gray
                    )
                    .frame(
                        maxWidth: .infinity
                    )
                }
                .buttonStyle(
                    PlainButtonStyle()
                )
            }
        }
        .padding(.top, 10)
        .padding(.bottom, 8)
        .background(Color.white)
        .clipShape(
            RoundedRectangle(
                cornerRadius: 22
            )
        )
        .shadow(
            color: Color.black.opacity(0.10),
            radius: 12,
            x: 0,
            y: -3
        )
        .padding(
            .horizontal,
            10
        )
    }
}
