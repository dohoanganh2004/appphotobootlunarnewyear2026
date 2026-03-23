abstract class Imapper2<E, D> {
  E toEntity(D dto);
  D toDto(E entity);
}
